// main.zig v1.0.1

const std = @import("std");

pub fn Print(text: []const u8) void {
    std.debug.print("{s}\n", .{text});
}

pub fn main() !void {
    var buf: [1024]u8 = [_]u8{0} ** 1024; //hardcoded,
    var offset: usize = 0; //testing
    const size: usize = 100; //hardcoded
    const second_size: usize = 100;

    // check if size is more than buffer
    if (offset + size > buf.len) return error.OutOfMemory;

    // put memories into the buffer
    const ptr = buf[offset .. offset + size];

    offset += size;

    // 1st memory completed in buffer
    // 2nd memory

    const second_ptr: []u8 = buf[offset .. offset + second_size];

    offset += second_size;

    // const text = "Hello, World!";

    Print(ptr);
    Print("Second memory:");
    Print(second_ptr);
}
