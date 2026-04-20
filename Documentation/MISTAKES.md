# Documentation for Programming Flaws

## Mistakes done
Problem: used const for buffer

```zig
var buf: [1024]u8 = undefined; //hardcoded
```

Why its wrong:

If const is used instead of var, the buffer is immutable therefore no memory can be allocated into it

Info:

Fixed in v0.0.1

Problem: Buffer not initialized

```zig
var buf: [1024]u8 = undefined; //hardcoded, 
```

Why its wrong:

Buffer not initialized makes it no meaningful as nothing is ever written

Info:

Fixed in v1.0.2

Problem: No address of operator

```zig
allocateTest.init(buf);
```

Why its wrong:

Array literal requires & to coerce to slice type []u8
