// main.zig

const std = @import("std");
const la = @import("lib/LinearAllocator.zig");

pub fn main() !void {
    var buf: [1024]u8 = [_]u8{0} ** 1024;
    const size: usize = 200; // temporary

    var testAllocate = la.LinearAllocator.init(&buf);

    const ptr = try testAllocate.alloc(u32, size);

    @memset(ptr, 'A');

    std.debug.print("{s}", .{ptr});
}
