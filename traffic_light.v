module traffic_light(

input clk,
input rst,

output reg red,
output reg green,
output reg yellow

);

reg [1:0] state;

reg [2:0] count;

parameter GREEN=2'b00;
parameter RED=2'b01;
parameter YELLOW=2'b10;

always @(posedge clk or posedge rst)

begin

if(rst)

begin

count<=0;

state<=GREEN;

end

else

begin

count<=count+1;

case(state)

GREEN:

begin

if(count==5)

begin

state<=YELLOW;

count<=0;

end

end


YELLOW:

begin

if(count==2)

begin

state<=RED;

count<=0;

end

end


RED:

begin

if(count==5)

begin

state<=GREEN;

count<=0;

end

end


default:

begin

state<=GREEN;

count<=0;

end

endcase

end

end



always @(*)

begin

red=0;
yellow=0;
green=0;

case(state)

GREEN:
green=1;

YELLOW:
yellow=1;

RED:
red=1;

endcase

end

endmodule