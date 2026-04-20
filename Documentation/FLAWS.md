# Documentation for Version Flaws

## Versions

### v0.0.1
Correctness Flaws

`buf` was const = fixed
`= undefined` means uninitialized garbage/0xAA bytes, nothing meaningful is ever written
`ptr` is a slice of uninitialized memory passed directly to Print
`Print` treating raw allocation bytes as a UTF-8 string makes no semantic sense

Structural/Design Flaws
5. offset is a local variable — dies when main exits, no persistent allocator state - Fixed V1.0.1
6. buf and offset are loose variables, not grouped into a struct - Fixed V1.0.1
7. No alloc function — allocation logic is inlined in main instead of encapsulated - Fixed V1.0.1
8. No reset function — no way to free the arena - Fixed V1.0.1
9. ptr is computed but never returned to a caller — the allocator hands out nothing
Safety Flaws
10. No alignment handling — offset += size ignores type alignment requirements
11. Bounds check exists (offset + size > buf.len) but there is no handling for zero-size allocations
12. Buffer size is hardcoded at 1024 with a magic number, no named constant
Zig-Specific Flaws
13. size is hardcoded to 100 — in a real allocator this is a parameter
14. offset is hardcoded to 0 at start but never persisted between calls
15. main returns !void but the error handling is never actually tested
Conceptual Flaws
16. There is no separation between the allocator itself and the code using it
17. There is no concept of an allocation "type" — you're allocating raw bytes with no type information