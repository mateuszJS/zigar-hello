const std = @import("std");

const Point = struct { x: f32, y: f32 };

const LinearGradient = struct {
    stops: []u32,
};

const RadialGradient = struct {
    // additional_field: u32 = 0, // UNCOMMENT THIS LINE
    stops: []u32,
};

const Fill = union(enum) {
    linear: LinearGradient,
    radial: RadialGradient,
};

// const Shape = struct { fill: Fill };

pub fn hello(fill: Fill) void {
    switch (fill) {
        .linear => |gradient| {
            std.debug.print("linear: {any}\n", .{gradient.stops});
            std.debug.print("linear: {d}\n", .{gradient.stops.len});
        },
        .radial => |gradient| {
            std.debug.print("radial: {any}\n", .{gradient.stops});
            std.debug.print("radial: {d}\n", .{gradient.stops.len});
        },
    }
    std.debug.print("Hello world!!!", .{});
}
