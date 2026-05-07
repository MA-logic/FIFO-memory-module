`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    09:22:22 05/07/2026 
// Design Name: 
// Module Name:    fifo 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module fifo(

input clk,
input rst,

input write,
input read,

input[7:0] data_in,

output reg[7:0] data_out,
output full,
output empty
 );
reg[7:0] mem[0:7];

reg[2:0] w_ptr;
reg[2:0] r_ptr;

reg[3:0] count;

assign full=(count==8);
assign empty=(count==0);

always @(posedge clk or posedge rst)begin

if (rst) begin

w_ptr<=0;
r_ptr<=0;
count<=0;
data_out<=0;
end

else begin

//write
if (write&&!full) begin
mem[w_ptr]<=data_in;
w_ptr<=w_ptr+1;
count<=count+1;
end
else if(write&&full)
$dispaly("FIFO overflow");
end

//read
if(read&&!empty)begin
data_out<=mem[r_ptr];
r_ptr<=r_ptr+1;
count<=count-1;
end
else if(write&&empty)
$display("FIFO undeflow");
end

endmodule

