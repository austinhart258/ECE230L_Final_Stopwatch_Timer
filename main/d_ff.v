//D flip-flop with asynchronous reset
module d_ff(
    input clk,
    input reset,
    input d,
    output reg q
);
    initial q = 1'b0;

    always @(posedge clk, posedge reset) begin
        if (reset)
            q <= 1'b0;
        else
            q <= d;
    end
endmodule
