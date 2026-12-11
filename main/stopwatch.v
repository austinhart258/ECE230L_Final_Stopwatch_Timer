//Stopwatch: Modulo 60 up counter
//Asynchronous reset
module full_adder(
    input A,
    input B,
    input Cin,
    output Y,
    output Cout
);
    assign Y = A ^ B ^ Cin;
    assign Cout = (A & B) | (A & Cin) | (B & Cin);
endmodule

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

module stopwatch(
    input clk,
    input rst,
    input en,
    output [5:0] state
);

    wire [5:0] sum;
    wire [5:0] carry;
    wire [5:0] next_state;

//Full adder goes between states
    full_adder fa0 (.A(state[0]), .B(1'b0), .Cin(en),       .Y(sum[0]), .Cout(carry[0]));
    full_adder fa1 (.A(state[1]), .B(1'b0), .Cin(carry[0]), .Y(sum[1]), .Cout(carry[1]));
    full_adder fa2 (.A(state[2]), .B(1'b0), .Cin(carry[1]), .Y(sum[2]), .Cout(carry[2]));
    full_adder fa3 (.A(state[3]), .B(1'b0), .Cin(carry[2]), .Y(sum[3]), .Cout(carry[3]));
    full_adder fa4 (.A(state[4]), .B(1'b0), .Cin(carry[3]), .Y(sum[4]), .Cout(carry[4]));
    full_adder fa5 (.A(state[5]), .B(1'b0), .Cin(carry[4]), .Y(sum[5]), .Cout(carry[5]));

//Wraps around once it gets to the end state.
    wire wrap = en & state[5] & state[4] & state[3] & ~state[2] & state[1] & state[0];

//If not wrapped next_state keeps the suma
    assign next_state = wrap ? 6'b000000 : sum;

//D_ff is the state holders    
    d_ff ff0 (.clk(clk), .reset(rst), .d(next_state[0]), .q(state[0]));
    d_ff ff1 (.clk(clk), .reset(rst), .d(next_state[1]), .q(state[1]));
    d_ff ff2 (.clk(clk), .reset(rst), .d(next_state[2]), .q(state[2]));
    d_ff ff3 (.clk(clk), .reset(rst), .d(next_state[3]), .q(state[3]));
    d_ff ff4 (.clk(clk), .reset(rst), .d(next_state[4]), .q(state[4]));
    d_ff ff5 (.clk(clk), .reset(rst), .d(next_state[5]), .q(state[5]));

endmodule
