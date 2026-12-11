//-----------------------------------------------------------------------------
//
// Title       : vga
// Design      : WZ
// Author      : IE
// Company     : AGH
//
//-----------------------------------------------------------------------------
//
// File        : c:/My_Designs/WZ/src/vga.v
// Generated   : Wed Dec 10 10:21:16 2025
// From        : Interface description file
// By          : ItfToHdl ver. 1.0
//
//-----------------------------------------------------------------------------
//
// Description : 
//
//-----------------------------------------------------------------------------

`timescale 1ns / 1ps


module vga (clk, data, hsync, vsync, RGB, addr_vga, addr_h, addr_v);
	
//porty
input clk;
wire clk;
input [11:0] data;
wire [11:0] data;

output wire hsync;
output wire vsync;
output wire [11:0] RGB;	
output wire [18:0] addr_vga;
output wire [9:0] addr_h;
output wire [9:0] addr_v;


reg [9:0] cnt_h = 0;
reg [9:0] cnt_v = 0;
reg [18:0] cnt_addr = 0;

//Podzial zegara na 25 Mhz
reg [1:0] div = 2'b00;
always @(posedge clk)
	div <= div +1;
wire clk25 = div[1];

wire [11:0] dataprim;

always @(posedge clk25) 
begin  
	cnt_h <= cnt_h+1;  
	if ((cnt_h < 640) && (cnt_v <480))
		cnt_addr <= cnt_addr +1; 
		
	if(cnt_h == 799)
		begin
			cnt_h <= 0;
			cnt_v <= cnt_v +1;
			if(cnt_v == 524)  //koniec ramki 
				begin
					cnt_v<=0; 
					cnt_addr <= 0;
				end
		end	
	
	
end	  

//Sygna� jest periodyczny wi�c mo�na przesun�� dane kolor�w
//na pocz�tek licznika, a synchronizacj�, front i back porch 
//na koniec	
//640 px obrazu + 16 px BP + 128 px hsync + 16 px FP
assign hsync = ~(((640 + 16) <= cnt_h) && ((640 + 16 + 96) > cnt_h)); 
//480 + 29 + 2 +10
assign vsync = ~(((480 + 10) <= cnt_v) && ((480 + 10 + 2) > cnt_v));	 
assign dataprim =((cnt_h == 640 -29) || (cnt_v == 29)) ? 12'b000011110000 : data;
assign RGB = ((cnt_h < 640) && (cnt_v <480)) ? dataprim : 12'b000000000000;	  

assign addr_vga = cnt_addr;
assign addr_h = cnt_h;
assign addr_v = cnt_v;

endmodule