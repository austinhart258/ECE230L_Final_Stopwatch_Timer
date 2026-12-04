//StopWatch: Modulo-60 Counter
module stopwatch(
    input clk,
    input rst,
    input en,
    output reg [5:0] state    //6-bits to represent the highest number 59
);

always @(posedge clk, posedge rst) begin
    if (rst) begin
        state <= 6'b000000;
    end else if (en) begin
        state <= state + en;
    end else if (!en) begin
        state <= state;
    end    
end 
   
endmodule




