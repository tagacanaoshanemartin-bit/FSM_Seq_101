module clk_div(clkOut, clkOut2, clkIn);
    input clkIn;
    output reg clkOut = 1'b0;
    output reg clkOut2 = 1'b0; 

    // cpld clock speed is 50Mhz
    parameter integer ticksAtHalfSec = 150_000_000;
    reg[27:0] tickCount = 28'b0; 

    always @(posedge clkIn) begin
        if(tickCount == (ticksAtHalfSec - 1)) begin 
            clkOut <= ~clkOut;
            clkOut2 <= ~clkOut;

            tickCount <= 28'b0;
        end 
        else tickCount <= tickCount + 1;
    end 
endmodule