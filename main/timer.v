// Timer: down-counter with synchronous load
module timer(
    input clk,
    input rst,                  // async reset
    input en,                   // 1 = run, 0 = pause
    input load,                 // 1 = load "load_value" on next clock edge
    input [5:0] load_value,     // value to count down from
    output [5:0] state          // current timer value
);

    wire [5:0] next_state;

    // Down-counter via toggle
    wire [5:0] dec;
    assign dec[0] = ~state[0];
    assign dec[1] = state[1] ^ ~state[0];
    assign dec[2] = state[2] ^ (~state[0] & ~state[1]);
    assign dec[3] = state[3] ^ (~state[0] & ~state[1] & ~state[2]);
    assign dec[4] = state[4] ^ (~state[0] & ~state[1] & ~state[2] & ~state[3]);
    assign dec[5] = state[5] ^ (~state[0] & ~state[1] & ~state[2] & ~state[3] & ~state[4]);

    wire at_zero = (state == 6'd0);

    // Nested muxes set the priorities: load > en
    wire [5:0] run_state = (en & ~at_zero) ? dec : state;
    assign next_state = load ? load_value : run_state;

    // State register: six D flip-flops
    d_ff ff0 (.clk(clk), .reset(rst), .d(next_state[0]), .q(state[0]));
    d_ff ff1 (.clk(clk), .reset(rst), .d(next_state[1]), .q(state[1]));
    d_ff ff2 (.clk(clk), .reset(rst), .d(next_state[2]), .q(state[2]));
    d_ff ff3 (.clk(clk), .reset(rst), .d(next_state[3]), .q(state[3]));
    d_ff ff4 (.clk(clk), .reset(rst), .d(next_state[4]), .q(state[4]));
    d_ff ff5 (.clk(clk), .reset(rst), .d(next_state[5]), .q(state[5]));

endmodule