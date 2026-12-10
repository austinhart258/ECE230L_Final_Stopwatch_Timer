// Timer: down-counter with synchronous load
// Priority: rst > load > en
// - rst  : asynchronous reset to 0
// - load : synchronously load load_value
// - en   : count down each clock edge; pause when 0
// - stops (holds) at 0 and does not wrap around
module timer(
    input clk,
    input rst,                  // async reset (active high)
    input en,                   // 1 = run, 0 = pause
    input load,                 // 1 = load "load_value" on next clock edge
    input [5:0] load_value,     // value to count down from
    output reg [5:0] state      // current timer value
);

    // Down-counter via toggle pattern (no subtractor needed):
    // bit i toggles when all lower bits are 0.
    wire [5:0] dec;
    assign dec[0] = ~state[0];
    assign dec[1] = state[1] ^ ~state[0];
    assign dec[2] = state[2] ^ (~state[0] & ~state[1]);
    assign dec[3] = state[3] ^ (~state[0] & ~state[1] & ~state[2]);
    assign dec[4] = state[4] ^ (~state[0] & ~state[1] & ~state[2] & ~state[3]);
    assign dec[5] = state[5] ^ (~state[0] & ~state[1] & ~state[2] & ~state[3] & ~state[4]);

    wire at_zero = (state == 6'd0);

    // Nested muxes set the priorities: load > en (and stay at 0)
    wire [5:0] run_state  = (en && !at_zero) ? dec : state;
    wire [5:0] next_state = load ? load_value : run_state;

    always @(posedge clk, posedge rst) begin
        if (rst)
            state <= 6'd0;
        else
            state <= next_state;
    end

endmodule
