# Dylan Goodell

## Summary
A stopwatch and a timer for the Basys3 board written in Verilog. Switches pick the mode, run/pause/load, and the count shows on the seven-segment display and LEDs. No `+` or `-` operators are used. Everything is built from D flip-flops, full adders, muxes, and gates.

## Learned
- Building counters from flip-flops, gates, and full adders instead of `+` and `-`.
- A full adder with B = 0 can act as an incrementer.
- A down counter can flip bits with XORs instead of using a subtractor.
- Asynchronous vs. synchronous reset.

## Explanation of Logic
**d_ff:** Stores one bit. It copies `d` on the clock edge and `reset` clears it right away. Copied from previous projects.

**full_adder:** Adds three bits and gives a sum and a carry. Copied from previous projects.

**stopwatch:** Six full adders add `en` to the state so `en = 1` counts up and `en = 0` holds. At 59 a mux loads 0 to wrap back around. Six `d_ff`s store the count.

**timer:** Each bit flips when all lower bits are 0 which counts down using XORs. It stops at 0. Muxes pick `load_value` if `load = 1` otherwise count or hold. Six `d_ff`s store the count.

**top:** `sw[0]` picks stopwatch or timer and `sw[1]` runs or pauses the selected one. `sw[2]` loads `load_value` into the timer. A mux sends the selected count to the display.

## Dual Reset Explanation
Right now `btnC` goes straight into both modules' reset so one press clears both. To fix it put the mode in front of the reset. Make one reset signal for the stopwatch that is only active when `btnC` is pressed and the mode is stopwatch `sw[0] = 0`. Make another for the timer that is only active when `btnC` is pressed and the mode is timer `sw[0] = 1`. Wire the stopwatch's `rst` to the first and the timer's `rst` to the second instead of connecting both to `btnC`.

The mode that is switched off never sees a reset so it keeps its value.


#Austin Hart

##Summary

##Learned

##Explantion of Logic
