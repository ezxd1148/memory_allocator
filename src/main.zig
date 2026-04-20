// main.zig

const std = @import("std");

pub fn Print(text: []const u8) void {
    std.debug.print("{s}\n", .{text});
}

pub fn main() !void {
    var buf: [1024]u8 = undefined; //hardcoded
    var offset: usize = 0; //testing
    const size: usize = 100; //hardcoded

    // check if size is more than buffer
    if (offset + size > buf.len) return error.OutOfMemory;

    // put memories into the buffer
    const ptr = buf[offset .. offset + size];

    offset += size;

    // 1st memory completed in buffer

    // const text = "Hello, World!";

    Print(ptr);
}
