// main.zig v1.0.1

const std = @import("std");

// linear memory struct
const LinearAllocator = struct {
    buffer: []u8,
    offset: usize,

    // initialize outside buf provided to self buffer into struct
    pub fn init(buf: []u8) LinearAllocator {
        return .{ .buffer = buf, .offset = 0 };
    }

    pub fn alloc(self: *LinearAllocator, size: usize) ![]u8 {
        //check if size is more than buffer size
        if (self.offset + size > self.buffer.len) return error.OutOfMemory;

        // put size into buffer
        const ptr = self.buffer[self.offset .. self.offset + size];

        // set offset to the end of memory
        self.offset += size;

        // return partition
        return ptr;
    }

    // reset function to clear all memories in the buffer
    pub fn reset(self: *LinearAllocator) void {
        self.offset = 0;
    }
};

pub fn Print(text: []const u8) void {
    std.debug.print("{s}\n", .{text});
}

pub fn main() !void {
    var buf: [1024]u8 = [_]u8{0} ** 1024; //hardcoded,
    // var offset: usize = 0; //testing
    const size: usize = 100; //hardcoded
    const size2: usize = 200;

    // initialize buffer
    var allocateTest = LinearAllocator.init(&buf);

    // try to allocate 100 into the buffer
    const ptr = try allocateTest.alloc(size);

    // this is just to turn every memory to string
    @memset(ptr, 'A');

    // print ptr

    Print(ptr);

    // 2nd memory allocation
    const ptr2 = try allocateTest.alloc(size2);

    @memset(ptr2, 'B');

    Print(ptr2);

    // 3nd memory allocation, attempt to fail

    const ptr3 = try allocateTest.alloc(1024);

    @memset(ptr3, 'C');

    Print(ptr3);

    // reset buffer
    allocateTest.reset();
}
