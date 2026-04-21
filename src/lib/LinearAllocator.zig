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

    pub fn alloc(self: *LinearAllocator, comptime T: type, size: usize) ![]u8 {
        
        // get the alignment for type T
        const tsize = @sizeOf(T);
        const talign = @alignOf(T);
        
        const mask: usize = talign - 1;

        // align offset
        const aligned_offset = (self.offset + talign - 1) & ~mask;

        const totalsize = tsize * size;

        //check if size is more than buffer size
        if (aligned_offset + totalsize > self.buffer.len) return error.OutOfMemory;

        // put size into buffer
        const ptr = self.buffer[aligned_offset .. aligned_offset + totalsize];

        // set offset to the end of memory
        self.offset = aligned_offset + totalsize;

        // return pointer
        return ptr;
    }

    // reset function to clear all memories in the buffer
    pub fn reset(self: *LinearAllocator) void {
        self.offset = 0;
    }
};
