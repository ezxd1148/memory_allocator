// main.zig

const std = @import("std");

pub fn Print(text: []const u8) void {
    std.debug.print("{s}\n", .{text});
}

pub fn main() void {
    const text = "Hello, World!";
    Print(text);
}
