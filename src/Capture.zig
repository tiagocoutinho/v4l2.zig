//! Video capture struct.
//!
//! ## Basic capture
//!
//! ```zig
//! fn acquire() !void {
//!     const dev = try Device.fromId(0)                 // Open a device
//!     defer dev.deinit();
//!
//!     const capture = Capture.init(dev);               // Capture interface
//!     try capture.setFormat(1280, 960, .rgb24);        // Setup capture
//!     try capture.setFPS(30);
//!
//!     const stream = try capture.arm(2, .mmap);        // Arm the camera in memory map mode
//!     defer stream.deinit();
//!
//!     try stream.start();                              // Start the acquisition
//!     while (true) {
//!         var frame = try stream.next();               // Wait for a frame
//!         defer stream.free(&frame) catch {};          // Give back the frame when we're done with it
//!         std.debug.print("{f}\n", .{frame});          // Basic formatting
//!     }
//! }

const std = @import("std");
const v4l2 = @import("./v4l2.zig");
const ioctllib = @import("./ioctl.zig");

const Allocator = std.mem.Allocator;
const Device = v4l2.Device;
const BufType = v4l2.BufType;
const PixelFmt = v4l2.PixelFmt;
const Format = v4l2.Format;
const Memory = v4l2.Memory;
const Buffer = v4l2.Buffer;
const Frame = v4l2.Frame;
const Iterator = ioctllib.Iterator;

const Capture = @This();

device: Device,

/// Create a capture for a device
pub fn init(device: Device) Capture {
    return Capture{
        .device = device,
    };
}

/// Get current video capture format
pub fn getFormat(self: Capture) !Format {
    return self.device.getFormat(.video_capture);
}

/// Adjust the current video capture format
pub fn setFormat(self: Capture, width: u32, height: u32, pixel_format: PixelFmt) !void {
    return self.device.setFormat(.video_capture, width, height, pixel_format);
}

/// Get the current frame period
pub fn getTimePerFame(self: Capture) !v4l2.Fract {
    return self.device.getTimePerFame(.video_capture);
}

/// Get the current frames per second
pub fn getFPS(self: Capture) !f64 {
    return self.device.getFPS(.video_capture);
}

/// Set frame period
pub fn setTimePerFrame(self: Capture, fraction: v4l2.Fract) !void {
    return self.device.setTimePerFrame(.video_capture, fraction);
}

/// Set frames per second on the video capture
pub fn setFPS(self: Capture, fps: u32) !void {
    return self.device.setFPS(.video_capture, fps);
}

/// List supported formats via iterator
pub fn iterFormats(self: Capture) Iterator(v4l2.Fmtdesc) {
    return self.device.iterFormats(.video_capture);
}

/// List supported frames sizes via iterator
pub fn iterFrameSizes(self: Capture, pixel_format: v4l2.PixelFmt) Iterator(v4l2.Frmsizeenum) {
    return self.device.iterFrameSizes(pixel_format);
}

/// List supported frames intervals via iterator
pub fn iterFrameIntervals(self: Capture, pixel_format: v4l2.PixelFmt, width: u32, height: u32) Iterator(v4l2.Frmivalenum) {
    return self.device.iterFrameIntervals(pixel_format, width, height);
}

/// Start video capture stream
pub fn streamOn(self: Capture) !void {
    try self.device.streamOn(BufType.video_capture);
}

/// Stop video capture stream
pub fn streamOff(self: Capture) !void {
    try self.device.streamOff(BufType.video_capture);
}

/// Initiate memory mapped, user pointer or DMABUF based I/O.
/// `count` represents the nb of buffers in the request
pub fn requestBuffers(self: Capture, memory: Memory, count: u32) !v4l2.Requestbuffers {
    return self.device.requestBuffers(.video_capture, memory, count);
}

/// Query the status of a buffer
pub fn queryBuffer(self: Capture, index: u32) !v4l2.Buffer {
    return self.device.queryBuffer(.video_capture, index);
}

/// Enqueue the given bufer
pub fn enqueueBufferRaw(self: Capture, buffer: *v4l2.Buffer) !void {
    return self.device.enqueueBufferRaw(buffer);
}

/// Dequeue the next available buffer. If device is open in blocking mode it will
/// wait for a frame to be ready if needed. Otherwise it will return an error if
/// no frame is ready to read
pub fn dequeueBuffer(self: Capture, memory: Memory) !v4l2.Buffer {
    return self.device.dequeueBuffer(.video_capture, memory);
}

/// Create a memory map for the given buffer and return a reference to it
pub fn mmapBuffer(self: Capture, buffer: *v4l2.Buffer) ![]u8 {
    return self.device.mmapBuffer(buffer);
}

/// Free a previously created memory map
pub fn munmap(self: Capture, data: []u8) void {
    return self.device.munmap(data);
}

pub fn read(self: Capture, buf: []u8) !Frame {
    const n = try std.posix.read(self.device.fd, buf);
    var buff: Buffer = undefined;
    const fmt: Format = undefined;
    buff.bytesused = @intCast(n);
    return .{.buffer = buff, .data = buf[0..n], .fmt = fmt};
}

/// Helper tagged union for the different memory acquisition modes
/// Currently only mmap and userptr are supported
pub const MemoryMode = union(v4l2.Memory) {
    mmap: void,
    userptr: Allocator,
    overlay: void,
    dmabuf: void,

    const Self = @This();

    /// Prepare memory for the given buffer
    fn arm(self: Self, capture: Capture, buffer: *Buffer, format: Format) ![]u8 {
        switch (self) {
            .mmap => return try capture.mmapBuffer(buffer),
            .userptr => |allocator| {
                const size = format.fmt.pix.sizeimage;
                const mem = try allocator.alloc(u8, size);
                buffer.m.userptr = @intFromPtr(mem.ptr);
                buffer.length = size;
                return mem;
            },
            else => return error.NotImplemented,
        }
    }

    /// Free memory
    fn disarm(self: Self, capture: Capture, memory: []u8) void {
        switch (self) {
            .mmap => return capture.munmap(memory),
            .userptr => |allocator| allocator.free(memory),
            else => {},
        }
    }
};

/// A Video capture stream. To be used as an iterator
fn Stream(comptime nb_buffers: u32) type {
    return struct {
        capture: Capture,
        memoryMode: MemoryMode,
        format: Format,
        buffers: [nb_buffers]Buffer = undefined,
        memories: [nb_buffers][]u8 = undefined,

        const Self = @This();

        fn init(capture: Capture, memoryMode: MemoryMode) !Self {
            const format = try capture.getFormat();
            var result: Self = .{
                .capture = capture,
                .memoryMode = memoryMode,
                .format = format,
            };
            _ = try capture.requestBuffers(memoryMode, nb_buffers);

            for (0..nb_buffers) |index| {
                result.buffers[index] = try capture.queryBuffer(@intCast(index));
                const buf = &result.buffers[index];
                result.memories[index] = try memoryMode.arm(capture, buf, format);
                try capture.enqueueBufferRaw(buf);
            }

            return result;
        }

        pub fn deinit(self: Self) void {
            self.capture.streamOff() catch {
                std.log.warn("Failed to turn off stream", .{});
            };
            for (self.memories) |memory| {
                self.memoryMode.disarm(self.capture, memory);
            }
            _ = self.capture.requestBuffers(self.memoryMode, 0) catch {
                std.log.warn("Failed to free buffers", .{});
            };
        }

        /// Start the stream
        pub fn start(self: Self) !void {
            return self.capture.streamOn();
        }

        /// Stop the stream
        pub fn stop(self: Self) !void {
            return self.capture.streamOff();
        }

        /// Get the next frame, blocking if necessary until a frame is ready
        pub fn next(self: Self) !Frame {
            const buffer = try self.capture.dequeueBuffer(self.memoryMode);
            const data = self.memories[buffer.index][0..buffer.bytesused];

            return .{ .buffer = buffer, .data = data, .fmt = self.format };
        }

        /// Free the frame so its data can be reused
        pub fn free(self: Self, frame: *Frame) !void {
            return self.capture.enqueueBufferRaw(&frame.buffer);
        }
    };
}

/// Arm the device with N mmap buffers ready for video capture. The number of buffers
/// must be known at compile time
pub fn arm(self: Capture, comptime nb_buffers: u32, mode: MemoryMode) !Stream(nb_buffers) {
    return Stream(nb_buffers).init(self, mode);
}

const StreamDynamic = struct {
    allocator: Allocator,
    capture: Capture,
    memoryMode: MemoryMode,
    format: Format,
    buffers: []Buffer,
    memories: [][]u8,

    const Self = @This();

    fn init(allocator: Allocator, capture: Capture, memoryMode: MemoryMode, nb_buffers: u32) !Self {
        const format = try capture.getFormat();
        var result: Self = .{
            .allocator = allocator,
            .capture = capture,
            .memoryMode = memoryMode,
            .format = format,
            .buffers = try allocator.alloc(Buffer, nb_buffers),
            .memories = try allocator.alloc([]u8, nb_buffers),
        };
        _ = try capture.requestBuffers(memoryMode, nb_buffers);

        for (0..nb_buffers) |index| {
            result.buffers[index] = try capture.queryBuffer(@intCast(index));
            const buf = &result.buffers[index];
            result.memories[index] = try memoryMode.arm(capture, buf, format);
            try capture.enqueueBufferRaw(buf);
        }

        return result;
    }

    pub fn deinit(self: Self) void {
        self.capture.streamOff() catch {
            std.log.warn("Failed to turn off stream", .{});
        };
        for (self.memories) |memory| {
            self.memoryMode.disarm(self.capture, memory);
        }
        _ = self.capture.requestBuffers(self.memoryMode, 0) catch {
            std.log.warn("Failed to free buffers", .{});
        };
        self.allocator.free(self.buffers);
        self.allocator.free(self.memories);
    }

    pub fn start(self: Self) !void {
        return self.capture.streamOn();
    }

    pub fn stop(self: Self) !void {
        return self.capture.streamOff();
    }

    pub fn next(self: Self) !Frame {
        const buffer = try self.capture.dequeueBuffer(self.memoryMode);
        const data = self.memories[buffer.index][0..buffer.bytesused];

        return .{ .buffer = buffer, .data = data, .fmt = self.format };
    }

    pub fn free(self: Self, frame: *Frame) !void {
        _ = try self.capture.enqueueBufferRaw(&frame.buffer);
    }
};

/// Same as `arm` but the nb_buffers may not be known at comptime
pub fn armDynamic(self: Capture, allocator: Allocator, nb_buffers: u32, mode: MemoryMode) !StreamDynamic {
    return StreamDynamic.init(allocator, self, mode, nb_buffers);
}
