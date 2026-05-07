const std = @import("std");
const v4l2 = @import("./v4l2.zig");
const ioctllib = @import("./ioctl.zig");

pub const Fd = std.posix.fd_t;
const Dir = std.Io.Dir;
const linux = std.os.linux;
const PREFIX = "/dev/video";
const IOC = v4l2.IOC;
const ioctl = ioctllib.ioctl;
const Iterator = ioctllib.Iterator;
const BaseIterator = ioctllib.BaseIterator;

pub fn f64ToRational(x: f64) struct { numerator: u32, denominator: u32 } {
    const maxU32 = std.math.maxInt(u32);
    const max_denominator = std.math.Min(maxU32, maxU32 / x);

    const a = std.math.abs(x);

    // Initialize continued fraction variables
    var num1: u64 = 1;
    var num2: u64 = 0;
    var den1: u64 = 0;
    var den2: u64 = 1;
    var b: u64 = @as(u64, @intFromFloat(a));
    var f = a - @as(f64, @floatFromInt(b));

    // Continued fraction algorithm
    while (f > std.math.f64_epsilon and den2 <= max_denominator) {
        const reciprocal = 1.0 / f;
        b = @as(u64, @intFromFloat(reciprocal));
        f = reciprocal - @as(f64, @floatFromInt(b));

        // Update numerator and denominator
        const new_num = b * num1 + num2;
        const new_den = b * den1 + den2;

        // Check for overflow
        if (new_num > std.math.maxInt(u32) or new_den > std.math.maxInt(u32)) break;

        num2 = num1;
        num1 = new_num;
        den2 = den1;
        den1 = new_den;
    }
    return .{ .numerator = @as(u32, @intCast(num1)), .denominator = @as(u32, @intCast(den1)) };
}

pub fn open(path: []const u8) !Fd {
    const path0 = try std.posix.toPosixPath(path);
    const perm: linux.mode_t = 0o664;
    const dir = std.os.linux.AT.FDCWD;
    return std.posix.openatZ(dir, &path0, .{ .ACCMODE = .RDWR, .NONBLOCK = false }, perm);
}

pub fn close(fd: Fd) void {
    _ = std.os.linux.close(fd);
}

pub fn getIndex(path: []const u8) !u8 {
    return try std.fmt.parseInt(u8, path[PREFIX.len..], 10);
}

pub fn queryCapability(fd: Fd) !v4l2.Capability {
    var cap: v4l2.Capability = undefined;
    try ioctl(fd, IOC.querycap, &cap);
    return cap;
}

pub fn getFormat(fd: Fd, buffer_type: v4l2.BufType) !v4l2.Format {
    var fmt: v4l2.Format = undefined;
    fmt.type = buffer_type;
    try ioctl(fd, IOC.g_fmt, &fmt);
    return fmt;
}

pub fn iterFormats(fd: Fd, buffer_type: v4l2.BufType) Iterator(v4l2.Fmtdesc) {
    var fmt: v4l2.Fmtdesc = undefined;
    fmt.type = buffer_type;
    return Iterator(v4l2.Fmtdesc).init(fd, IOC.enum_fmt, fmt);
}

pub fn iterFrameSizes(fd: Fd, pixel_format: v4l2.PixelFmt) Iterator(v4l2.Frmsizeenum) {
    var fmt: v4l2.Frmsizeenum = undefined;
    fmt.pixel_format = pixel_format;
    return Iterator(v4l2.Frmsizeenum).init(fd, IOC.enum_framesizes, fmt);
}

pub fn iterFrameIntervals(fd: Fd, pixel_format: v4l2.PixelFmt, width: u32, height: u32) Iterator(v4l2.Frmivalenum) {
    var fmt: v4l2.Frmivalenum = undefined;
    fmt.pixel_format = pixel_format;
    fmt.width = width;
    fmt.height = height;
    return Iterator(v4l2.Frmivalenum).init(fd, IOC.enum_frameintervals, fmt);
}

pub fn iterInputs(fd: Fd) Iterator(v4l2.Input) {
    const inp: v4l2.Input = undefined;
    return Iterator(v4l2.Input).init(fd, IOC.enuminput, inp);
}

pub const ControlIterator = struct {
    it: BaseIterator(v4l2.QueryExtCtrl),

    fn init(fd: Fd) ControlIterator {
        var ctrl: v4l2.QueryExtCtrl = undefined;
        ctrl.id = v4l2.cv4l2.V4L2_CTRL_FLAG_NEXT_CTRL | v4l2.cv4l2.V4L2_CTRL_FLAG_NEXT_COMPOUND;
        return .{ .it = .init(fd, IOC.query_ext_ctrl, ctrl) };
    }
    pub fn next(self: *ControlIterator) !?v4l2.QueryExtCtrl {
        self.it.obj.id |= v4l2.cv4l2.V4L2_CTRL_FLAG_NEXT_CTRL | v4l2.cv4l2.V4L2_CTRL_FLAG_NEXT_COMPOUND;
        while (try self.it.next()) |ctrl| {
            if (ctrl.flags.DISABLED) {
                continue;
            }
            return ctrl;
        }
        return null;
    }
};

pub fn iterControls(fd: Fd) ControlIterator {
    return ControlIterator.init(fd);
}

pub fn iterMenu(fd: Fd, ctrl_id: u32) Iterator(v4l2.QueryMenu) {
    var query: v4l2.QueryMenu = undefined;
    query.id = ctrl_id;
    return Iterator(v4l2.QueryMenu).init(fd, IOC.querymenu, query);
}

pub fn setControlValue(fd: Fd, ctrl_id: u32, value: i32) !void {
    var control: v4l2.Control = .{ .id = ctrl_id, .value = value };
    try ioctl(fd, .s_ctrl, &control);
}

pub fn getControlValue(fd: Fd, ctrl_id: u32) !i32 {
    var control: v4l2.Control = undefined;
    control.id = ctrl_id;
    try ioctl(fd, .g_ctrl, &control);
    return control.value;
}

pub fn setFormat(fd: Fd, buffer_type: v4l2.BufType, width: u32, height: u32, pixel_format: v4l2.PixelFmt) !void {
    var fmt: v4l2.Format = undefined;
    fmt.type = buffer_type;
    fmt.fmt.pix.pixelformat = pixel_format;
    fmt.fmt.pix.field = v4l2.Field.any;
    fmt.fmt.pix.width = width;
    fmt.fmt.pix.height = height;
    fmt.fmt.pix.bytesperline = 0;
    fmt.fmt.pix.sizeimage = 0;
    try ioctl(fd, IOC.s_fmt, &fmt);
}

pub fn getTimePerFame(fd: Fd, buffer_type: v4l2.BufType) !v4l2.Fract {
    var arg: v4l2.Streamparm = undefined;
    arg.type = buffer_type;
    try ioctl(fd, IOC.g_parm, &arg);
    if (buffer_type == v4l2.BufType.video_output) {
        return arg.parm.output.timeperframe;
    }
    return arg.parm.capture.timeperframe;
}

pub fn getFPS(fd: Fd, buffer_type: v4l2.BufType) !f64 {
    const tpf = try getTimePerFame(fd, buffer_type);
    const d: f64 = @floatFromInt(tpf.denominator);
    const n: f64 = @floatFromInt(tpf.numerator);
    return d / n;
}

pub fn setTimePerFrame(fd: Fd, buffer_type: v4l2.BufType, fraction: v4l2.Fract) !void {
    var arg: v4l2.Streamparm = undefined;
    arg.type = buffer_type;
    if (buffer_type == v4l2.BufType.video_capture) {
        arg.parm.capture.timeperframe = fraction;
    } else {
        arg.parm.output.timeperframe = fraction;
    }
    try ioctl(fd, IOC.s_parm, &arg);
}

pub fn setFPS(fd: Fd, buffer_type: v4l2.BufType, fps: u32) !void {
    const tpf = v4l2.Fract{ .numerator = 1, .denominator = fps };
    try setTimePerFrame(fd, buffer_type, tpf);
}

pub fn requestBuffers(fd: Fd, buffer_type: v4l2.BufType, memory: v4l2.Memory, count: u32) !v4l2.Requestbuffers {
    var request: v4l2.Requestbuffers = undefined;
    request.type = buffer_type;
    request.memory = memory;
    request.count = count;
    try ioctl(fd, IOC.reqbufs, &request);
    return request;
}

pub fn queryBuffer(fd: Fd, buffer_type: v4l2.BufType, index: u32) !v4l2.Buffer {
    var buffer: v4l2.Buffer = undefined;
    buffer.type = buffer_type;
    buffer.index = index;
    try ioctl(fd, IOC.querybuf, &buffer);
    return buffer;
}

pub fn enqueueBufferRaw(fd: Fd, buffer: *v4l2.Buffer) !void {
    try ioctl(fd, IOC.qbuf, buffer);
}

pub fn enqueueBuffer(fd: Fd, buffer_type: v4l2.BufType, memory: v4l2.Memory, index: u32, size: u32) !v4l2.Buffer {
    var buffer: v4l2.Buffer = undefined;
    buffer.type = buffer_type;
    buffer.memory = memory;
    buffer.index = index;
    buffer.bytesused = size;
    buffer.field = v4l2.Field.none;
    const ts = std.time.microTimestamp();
    buffer.timestamp.sec = @divTrunc(ts, 1_000_000);
    buffer.timestamp.usec = @rem(ts, 1_000_000);
    try enqueueBufferRaw(fd, &buffer);
    return buffer;
}

pub fn dequeueBuffer(fd: Fd, buffer_type: v4l2.BufType, memory: v4l2.Memory) !v4l2.Buffer {
    var buffer: v4l2.Buffer = undefined;
    buffer.index = 0;
    buffer.type = buffer_type;
    buffer.memory = memory;
    try ioctl(fd, IOC.dqbuf, &buffer);
    return buffer;
}

pub fn streamOn(fd: Fd, buffer_type: v4l2.BufType) !void {
    try ioctl(fd, IOC.streamon, @constCast(&buffer_type));
}

pub fn streamOff(fd: Fd, buffer_type: v4l2.BufType) !void {
    try ioctl(fd, IOC.streamoff, @constCast(&buffer_type));
}

pub fn dequeueEvent(fd: Fd) !v4l2.Event {
    var event: v4l2.Event = undefined;
    try ioctl(fd, IOC.dqevent, &event);
    return event;
}

pub fn mmapBuffer(fd: Fd, buffer: *v4l2.Buffer) ![]u8 {
    return std.posix.mmap(null, buffer.length, std.posix.PROT.READ | std.posix.PROT.WRITE, .{ .TYPE = .SHARED }, fd, buffer.m.offset);
}

pub fn munmap(memory: []u8) void {
    std.posix.munmap(@alignCast(memory));
}

pub fn getInput(fd: Fd) !u32 {
    var index: u32 = undefined;
    try ioctl(fd, IOC.g_input, &index);
    return index;
}

pub fn setInput(fd: Fd, index: u32) !void {
    try ioctl(fd, IOC.s_input, @constCast(&index));
}

pub fn getInputInfo(fd: Fd, index: u32) !v4l2.Input {
    var inp: v4l2.Input = undefined;
    inp.index = index;
    try ioctl(fd, IOC.enuminput, &inp);
    return inp;
}

pub const PathIterator = struct {
    io: std.Io,
    dir: Dir,
    iterator: Dir.Iterator,

    pub fn init(io: std.Io) !PathIterator {
        var dir = try std.Io.Dir.openDirAbsolute(io, "/dev", .{ .iterate = true, .access_sub_paths = false, .follow_symlinks = false });
        return PathIterator{
            .io = io,
            .dir = dir,
            .iterator = dir.iterate(),
        };
    }

    fn is_video(entry: Dir.Entry) bool {
        // Check for entries starting with "video" followed by digits
        if (entry.kind != .character_device) {
            return false;
        }
        if (!std.mem.startsWith(u8, entry.name, "video")) {
            return false;
        }
        for (entry.name["video".len..]) |c| {
            if (!std.ascii.isDigit(c)) {
                return false;
            }
        }
        return true;
    }

    pub fn deinit(self: *PathIterator) void {
        self.dir.close(self.io);
    }

    /// Returns the next V4L2 device path or null if no more devices are found.
    /// The caller is responsible for freeing the returned path.
    pub fn next_entry(self: *PathIterator) !?Dir.Entry {
        while (try self.iterator.next(self.io)) |entry| {
            if (is_video(entry)) {
                return entry;
            }
        }
        return null;
    }

    pub fn next_name(self: *PathIterator) !?[]const u8 {
        const entry = try self.next_entry() orelse return null;

        return entry.name;
    }

    pub fn next(self: *PathIterator, out_buffer: []u8) !?[]u8 {
        const name = try self.next_name() orelse return null;
        return try self.dir.realpath(name, out_buffer);
    }

    pub fn next_index(self: *PathIterator) !?u8 {
        const name = try self.next_name() orelse return null;
        return try std.fmt.parseUnsigned(u8, name["video".len..], 10);
    }
};

pub fn device_paths(io: std.Io, allocator: std.mem.Allocator) !void {
    const dir = try std.Io.Dir.openDirAbsolute(io, "/dev", .{ .iterate = true, .access_sub_paths = false, .follow_symlinks = false });
    defer dir.close(io);
    var walk = try Dir.walkSelectively(dir, allocator);
    defer walk.deinit();
    while (try walk.next(io)) |entry| {
        if (std.mem.startsWith(u8, entry.path, "video")) {
            std.debug.print("{s} {s}\n", .{ entry.basename, entry.path });
        }
    }
}
