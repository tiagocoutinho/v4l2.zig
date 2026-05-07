const std = @import("std");
const v4l2 = @import("v4l2");

const print = std.debug.print;

pub const std_options: std.Options = .{
    .log_level = .debug,
};

fn list_formats(dev: v4l2.Device) !void {
    const capture = v4l2.Capture.init(dev);

    const curr_fmt = (try capture.getFormat()).fmt.pix;
    const curr_fps = try capture.getFPS();
    var formats = capture.iterFormats();
    print("Formats:\n", .{});
    while (try formats.next()) |format| {
        print("  [{}] {s} {s}\n", .{ format.index, @tagName(format.pixelformat), format.description });

        var sizes = capture.iterFrameSizes(format.pixelformat);
        while (try sizes.next()) |size| {
            if (size.type == v4l2.Frmsizetypes.discrete) {
                const width = size.m.discrete.width;
                const height = size.m.discrete.height;
                print("    {}x{} - FPS: ", .{ width, height });

                var intervals = capture.iterFrameIntervals(size.pixel_format, width, height);
                while (try intervals.next()) |interval| {
                    const fps = interval.m.discrete.denominator / interval.m.discrete.numerator;
                    print("{}, ", .{fps});
                }
                print("\n", .{});
            } else {
                const step = size.m.stepwise;
                print("    [{}:{}:{}]x[{}:{}:{}]\n", .{ step.min_width, step.max_width, step.step_width, step.min_height, step.max_height, step.step_height });
            }
        }
    }

    print("Current format: {}x{} {f} at {d} FPS\n", .{ curr_fmt.width, curr_fmt.height, curr_fmt.pixelformat, curr_fps });
}

fn show_info(dev: v4l2.Device, caps: v4l2.Capability) !void {
    print("Driver: {s}\n", .{caps.driver});
    print("Card: {s}\n", .{caps.card});
    print("Bus: {s}\n", .{caps.bus_info});
    print("Capabilities: {f}\n", .{caps.capabilities});
    print("Device capabilities: {f}\n", .{caps.device_caps});
    if (caps.device_caps.VIDEO_CAPTURE == true) {
        print("Active input index: {}\n", .{try dev.getInput()});
    }
}

fn list_inputs(dev: v4l2.Device) !void {
    print("Inputs:\n", .{});
    var inputs = dev.iterInputs();
    while (try inputs.next()) |input| {
        //print("  name={s}, type={f} status={f} caps={f}\n", .{input.name, input.type, input.status, input.capabilities});
        print("  {f}\n", .{input});
    }
}

fn list_devices(io: std.Io) !void {
    var paths = try v4l2.PathIterator.init(io);
    defer paths.deinit();
    while (try paths.next_index()) |path| {
        try list_device(path);
        print("\n", .{});
    }
}

pub fn list_device(n: u8) !void {
    const dev = try v4l2.Device.fromId(n);
    var path: [64]u8 = undefined;
    print("Device: {s}\n", .{try dev.getPath(&path)});
    defer dev.deinit();
    const caps = try dev.queryCapability();
    try show_info(dev, caps);
    if (caps.device_caps.VIDEO_CAPTURE == true) {
        try list_inputs(dev);
        //try list_formats(dev);
        try list_controls(dev);
    }
}

pub fn list_controls(dev: v4l2.Device) !void {
    print("Controls:\n", .{});
    var it = dev.iterControls();
    while (try it.next()) |control| {
        if (control.type == .ctrl_class) {
            print("  {s}:\n", .{control.name});
            continue;
        }
        print("    #{} name='{s}' type={s}", .{ control.id, control.name, @tagName(control.type) });
        if (control.canGetValue()) {
            print(" value={}", .{dev.getControlValue(control.id) catch -99999});
        }
        if (control.type == .menu) {
            print(" options = [", .{});
            var options = dev.iterMenu(control.id);
            while (try options.next()) |option| {
                print("{s}, ", .{option.m.name});
            }
            print("]", .{});
        }
        print("\n", .{});
    }
}

pub fn main(init: std.process.Init) !void {
    try v4l2.device_paths(init.io, init.gpa);
    //try list_devices(init.io);
}
