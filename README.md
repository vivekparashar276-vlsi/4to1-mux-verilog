# 4-to-1 Multiplexer (Verilog)

Simple 4 to 1 multiplexer in Verilog. Four inputs go in and `sel` decides which one
comes out. Made this for my digital design practice.

```
sel = 00  ->  y = in[0]
sel = 01  ->  y = in[1]
sel = 10  ->  y = in[2]
sel = 11  ->  y = in[3]
```

It is a combinational circuit, so there is no clock and nothing is stored. The
output changes as soon as the inputs change.

## Files

- `mux4to1.v` - the mux
- `mux4to1_tb.v` - testbench

## Run (Icarus Verilog)

```
iverilog -g2012 -o mux mux4to1.v mux4to1_tb.v
vvp mux
gtkwave mux4to1.vcd
```

## Output

The testbench keeps the inputs fixed, walks `sel` through all four values and
checks the output against the input that was selected.

```
  in = 1010
  sel   y   expected
   00    0      0
   01    1      1
   10    0      0
   11    1      1
  in = 0110
  sel   y   expected
   00    0      0
   01    1      1
   10    1      1
   11    0      0
  errors = 0
  all cases passed
```

## Note

The `case` is inside `always @(*)`, which means the block runs again whenever any
input changes. All four values of `sel` are covered, so `y` always gets a value and
no latch is created. If a case is left out, the tool has to hold the old value and
that is how an accidental latch shows up in a combinational block.

`y` is declared as `reg` only because it is assigned inside an `always` block. It is
still a wire in the hardware, not a flip flop.

The same thing can be written in one line as `assign y = in[sel];` and it works,
but I wrote the case version because it is easier to read and it is closer to how
the mux is drawn.
