//-----------------------------------------------------------------------------
//
// Title       : Debouncer
// Design      : Debouncer
// Author      : PJR
// Company     : AGH
//
//-----------------------------------------------------------------------------
//
// Description : Simple debounce circuit
//
//-----------------------------------------------------------------------------

`timescale 1 ns / 1 ps


module Debouncer (CLK, PUSH, PE);
		 
input CLK;	// 100 MHz clock
input PUSH;	// pushbutton entry
output PE;	// debounced output

wire CLK;
wire PUSH;
wire PE;
	
localparam DIVIDE_FACTOR = 1000000;
reg [23:0] clk_divider = 0;
reg [2:0] Delay; 			// debounce register 
wire CEI;

//Prescaler
always @(posedge CLK)	 
	if(clk_divider == DIVIDE_FACTOR)
		clk_divider =0;
	else
	  	clk_divider <= clk_divider + 1;

assign CEI = (clk_divider == DIVIDE_FACTOR) ? 1'b1 : 0'b0; 


//Debouncer 
always @(posedge CLK)  
			if(CEI)
				Delay <= {Delay[1:0], PUSH};	// shift register

assign PE = ((Delay == 3'b011) & CEI) ? 1 : 0;

	
endmodule