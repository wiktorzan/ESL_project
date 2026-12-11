//-----------------------------------------------------------------------------
//
// Title       : memory_buffer
// Design      : PROJEKT
// Author      : Wiktor
// Company     : AGH University of Krakow
//
//-----------------------------------------------------------------------------
//
// File        : C:/Users/Wiktor/Desktop/PROJEKT/PROJEKT/src/memory_buffer.v
// Generated   : Sun Jan  4 17:32:52 2026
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
//{module {memory_buffer}}

module memory_buffer ( data ,clk_i ,data_in ,EN ,addr_i ,addr_o ,clk_o );

parameter DIVISION_EXP = 4;

output [11:0] data;
reg [11:0] data;
input clk_i;
wire clk_i;
input [11:0] data_in;
wire [11:0] data_in;
input EN;
wire EN;
input [18:0] addr_i;
wire [18:0] addr_i;
input [18:0] addr_o;
wire [18:0] addr_o;
input clk_o;
wire clk_o;

//}} End of automatically maintained section

// Enter your statements here //	

//NWD(640, 480) = 16
//reg [11:0] memory [0:307199];							 //1200 * 2^(2*(4 - DIVISION_EXP))
reg [11:0] memory [0:153599];	
//reg [11:0] data_o = 0;	
reg [18:0] addr_o_r;

initial
	begin
		$readmemh("memory_init.mem", memory);
	end
	
always @(posedge clk_o)
	begin
		addr_o_r <=  addr_o;
	end
	
always @(posedge clk_i)
	begin
		if(EN && (addr_i < 153599))
			memory[addr_i] <= data_in;		
	end
	
always @(posedge clk_o)
	begin	
	   if(addr_o_r < 153599) begin
		data <= memory[addr_o_r];	
		end	
		else begin
		data <= 0;
		end	
	end			  
	

//assign data = data_o;

endmodule
