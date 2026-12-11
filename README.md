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


# Austin Hart

## Summary
A stopwatch/timer instantiation written in Verilog code language. Switches are used on a Basys3 board to switch between the stopwatch or timer as well as run/stop the timer, there is also a load factor that is implemented to the timer using a binary representation of numbers up to 32. The code is build using D flip-flops, full adders, mux and de-mux circuits, as well as logic gates.

## Learned
- How to build a counter using D flip flops and how to use full adders to implement the state holds to keep incrementing the counters.
- A down counter can flip bits with XORs instead of using subtractors.
- Neil really helped us understand more about how a circuit can be asynchronous vs. synchronous which I still had yet to fully understand until now.

The main difference I learned between a synchronous reset and an asynchronous reset is that especially in this assignment the clock itself is always synchronous as it tells every program what to do and when whereas to be asynchronous it would have to have the external factor of the reset through a button that we added. This external factor is what makes it asynchronous as it stops the 1hz pulse coming from the clock that the device is waiting for and automatically sets the counter register to 0's. Then the synchronous way to reset is through the combinational statement count detector that is waiting for the decimal 59 which uses a multiplexer to select the one output which is reset to 0. The timer however was different from that as it didn't use a full adder yet still used a D flip-flop the way that it increments down using the counter is through the assign statements where from my understanding it toggles the bits using XOR gates to determine the -1 effect that it does on the timer. Also the reset of the timer works differently than the stopwatch as it waits for all those toggled bits to be at zero before it stops the timer instead of resetting it holds the value of zero to end the timer until new load values are input.

## Explanation of Logic
Right now `btnC` goes straight into both modules' reset so one press clears both. To fix it put the mode in front of the reset. Make one reset signal for the stopwatch that is only active when `btnC` is pressed and the mode is stopwatch `sw[0] = 0`. Make another for the timer that is only active when `btnC` is pressed and the mode is timer `sw[0] = 1`. Wire the stopwatch's `rst` to the first and the timer's `rst` to the second instead of connecting both to `btnC`.

The mode that is switched off never sees a reset so it keeps its value.
