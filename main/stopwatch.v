// StopWatch: Modulo-60 up-counter (0 -> 59 -> 0)
// - Asynchronous reset to 0
// - en = 1 : count up each clock edge, wrapping from 59 back to 0
// - en = 0 : pause, hold current state
module stopwatch(
    input clk,
    input rst,              // async reset (active high)
    input en,               // 1 = run, 0 = pause
    output reg [5:0] state  // 6 bits to represent up to 59
);

    // Increment logic: adds en (1 or 0), so en = 0 re-uses the adder as "+ 0" (hold)
    wire [5:0] inc  = state + {5'b0, en};

    // Wrap from 59 back to 0 (only when actually counting)
    wire [5:0] next_state = (en && state == 6'd59) ? 6'd0 : inc;

    always @(posedge clk, posedge rst) begin
        if (rst)
            state <= 6'd0;
        else
            state <= next_state;
    end

endmodule
