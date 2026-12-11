//-----------------------------------------------------------------------------
//
// Title       : my_controller
// Design      : PROJEKT
// Author      : Wiktor
// Company     : AGH University of Krakow	   

// 			Rewritten to Verilog based on VHDL implementation by Mike Field <hamster@snap.net.nz>
//
//-----------------------------------------------------------------------------
//
// File        : C:/Users/Wiktor/Desktop/PROJEKT/PROJEKT/src/camera_controller.v
// Generated   : Tue Jan 27 17:31:01 2026
// From        : Interface description file
// By          : ItfToHdl ver. 1.0
//
//-----------------------------------------------------------------------------
//
// Description : 
//
//-----------------------------------------------------------------------------

`timescale 1ps / 1ps

//{{ Section below this comment is automatically maintained
//    and may be overwritten
//{module {camera_controller}}

module camera_controller ( clk ,resend ,config_finished ,sioc ,siod ,reset ,pwdn ,xclk );

input clk;
wire clk;
input resend;
wire resend;
output config_finished;
wire config_finished;
output sioc;
wire sioc;
inout siod;
wire siod;
output reset;
wire reset;
output pwdn;
wire pwdn;
output xclk;
wire xclk;

//}} End of automatically maintained section

// Enter your statements here //  

wire [15:0] command;
wire finished; 
wire taken;
wire send;		
localparam [7:0] camera_address = 8'h42;

ov7670_registers Inst_ov7670_registers(
.clk(clk),
.advance(taken),
.resend(resend),
.command(command),
.finished(finished)
);			   

i2c_sender Inst_i2c_sender(
.clk(clk),
.send(send),
.id(camera_address),
.regi(command[15:8]),
.value(command[7:0]),  
.siod(siod),
.sioc(sioc),
.taken(taken)
);

assign config_finished = finished;
assign send = ~finished;
assign reset = 1;
assign pwdn = 0;

//divider for camera
reg [1:0] clk_div = 0;
always @(posedge clk) begin
	clk_div <= clk_div + 1;
end	   
assign xclk = clk_div[1];	  






endmodule
