# Documentation for Programming Flaws

## Mistakes done
Problem: used const for buffer

```zig
var buf: [1024]u8 = undefined; //hardcoded
```

Why its wrong:

If const is used instead of var, the buffer is immutable therefore no memory can be allocated into it