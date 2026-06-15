`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.06.2026 14:46:57


module tb();
reg clk,rst;
wire green, yellow, red;

traffic_light t0(.clk(clk),.rst(rst),.green(green),.yellow(yellow),.red(red));
always #5 clk =~clk;
initial begin
clk =0;
rst =1;
#10;
rst =0;
#250;
$stop;


end
endmodule
