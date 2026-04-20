// LinearAllocator.zig v1.0.1

const std = @import("std");

// linear memory struct
pub const LinearAllocator = struct {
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
