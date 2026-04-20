# Simple Linear Memory Allocator (Bump Allocator) in Zig

> By ezxd1148

This project is a simple bump allocator wrote in Zig to study low-level programming 

# Overview

This project works by programming a memory allocator program specifically the linear memory allocator

It works by writing a total memory called buffer. In my code, the buffer is 1024. 

A linear memory allocator works by getting an offset from any outside program needing some memory. In my code, we hardcoded the offset to simplify things (v0.0.1). After the initial program has taken up some size, we assign a memory address to that program. Any program after that will have an offset starting from the memory address after the initial program.

## Disadvantages

However, linear memory has some flaws in it. For example, if we wanted to assign some memories to a program after the initial program; we must start after the current memory address. Meaning if the initial program memories were to be collected due to the user exits the initial program. Any program cannot take over the initial program's address. This leads to a fragmentation.

Of course, even though this memory allocation techniques has a flaw it is fast and actually efficient in some cases. For example, stack allocation in programming languages like C

## Limitation

Current limitation for version v1.0.1 is that it has no alignment. Meaning if u32 were to be allocated, my allocator doesnt guarantee that since u32 can only sits on memory divisible by 4 it will be allocated. Current supported bytes are only u8.

## Future Plan

- Add interactive GUI for memory allocating visualizer
- Cleaner Code