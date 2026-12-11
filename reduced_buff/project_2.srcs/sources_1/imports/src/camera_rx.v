//-----------------------------------------------------------------------------
//
// Title       : camera_rx
// Design      : PROJEKT
// Author      : Wiktor
// Company     : AGH University of Krakow
//
//-----------------------------------------------------------------------------
//
// File        : C:/Users/Wiktor/Desktop/PROJEKT/PROJEKT/src/camera_rx.v
// Generated   : Tue Jan 13 19:48:11 2026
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
//{module {camera_rx}}

module camera_rx ( data_o ,camera_i ,pclk ,addr_o ,vsync ,href ,px_ready ,mode );

output [11:0] data_o;
wire [11:0] data_o;
input [7:0] camera_i;
wire [7:0] camera_i;
input pclk;
wire pclk;
output [18:0] addr_o;
wire [18:0] addr_o;
input vsync;
wire vsync;
input href;
wire href;
output px_ready;
reg px_ready;
input [4:0] mode;
wire [4:0] mode;

//}} End of automatically maintained section

// Enter your statements here //

localparam LINE_BITS = 3;

reg [1:0] vstate = 2'b0;
reg [1:0] hstate = 2'b0; 
reg [18:0] main_cnt;	 
reg [9:0] line_cnt;
reg [15:0] data_reg; 

//v2
reg [7:0] part1;
reg [7:0] part2;

assign data_o = data_reg[11:0];	
assign addr_o = main_cnt;
always @(posedge pclk) begin	   
	vstate <= {vstate[0], vsync};
	hstate <= {hstate[0], href};   
	
	if(vstate == 2'b01) begin	  //restart frame
		main_cnt <= 0;	
		line_cnt <= ~0;
	end				 
	
	if(hstate == 2'b01) begin	  //restart line
		line_cnt<=0;
		px_ready<=1;
		
	end				 
	
		 
	if(line_cnt < 640 && px_ready) begin
		//zawsze dolicza do konca lini, nawet jesli liczba pixeli z kamery nie wynosi 640. 
		//moze to dac bledne piksele, ale broni przed rozsynchronizowaniem lini
		main_cnt <= main_cnt + 1; 
		line_cnt <= line_cnt + 1;  
	end
	
	if(href ==1) begin
		//data_reg <= {data_reg[7:0], camera_i};
		if(px_ready) part1 <= camera_i;
		else part2 <= camera_i;
		px_ready <= !px_ready;
	end			
	
	case (mode)
  5'd0:  data_reg = {part1[7:4], part1[3:0], part2[7:4], part2[3:0]};			  //.G.
  5'd1:  data_reg = {part1[7:4], part1[3:0], part2[3:0], part2[7:4]};			  //..R
  5'd2:  data_reg = {part1[7:4], part2[7:4], part1[3:0], part2[3:0]};			  //B..
  5'd3:  data_reg = {part1[7:4], part2[7:4], part2[3:0], part1[3:0]};			  //B..
  5'd4:  data_reg = {part1[7:4], part2[3:0], part1[3:0], part2[7:4]};			  //..R
  5'd5:  data_reg = {part1[7:4], part2[3:0], part2[7:4], part1[3:0]};			  //.G.

  5'd6:  data_reg = {part1[3:0], part1[7:4], part2[7:4], part2[3:0]};			  //BGR.
  5'd7:  data_reg = {part1[3:0], part1[7:4], part2[3:0], part2[7:4]};
  5'd8:  data_reg = {part1[3:0], part2[7:4], part1[7:4], part2[3:0]};//		  //
  5'd9:  data_reg = {part1[3:0], part2[7:4], part2[3:0], part1[7:4]};
  5'd10: data_reg = {part1[3:0], part2[3:0], part1[7:4], part2[7:4]};//
  5'd11: data_reg = {part1[3:0], part2[3:0], part2[7:4], part1[7:4]};

  5'd12: data_reg = {part2[7:4], part1[7:4], part1[3:0], part2[3:0]};
  5'd13: data_reg = {part2[7:4], part1[7:4], part2[3:0], part1[3:0]};
  5'd14: data_reg = {part2[7:4], part1[3:0], part1[7:4], part2[3:0]};//
  5'd15: data_reg = {part2[7:4], part1[3:0], part2[3:0], part1[7:4]};/////			//
  5'd16: data_reg = {part2[7:4], part2[3:0], part1[7:4], part1[3:0]};//
  5'd17: data_reg = {part2[7:4], part2[3:0], part1[3:0], part1[7:4]};

  5'd18: data_reg = {part2[3:0], part1[7:4], part1[3:0], part2[7:4]};
  5'd19: data_reg = {part2[3:0], part1[7:4], part2[7:4], part1[3:0]};
  5'd20: data_reg = {part2[3:0], part1[3:0], part1[7:4], part2[7:4]};//
  5'd21: data_reg = {part2[3:0], part1[3:0], part2[7:4], part1[7:4]};
  5'd22: data_reg = {part2[3:0], part2[7:4], part1[7:4], part1[3:0]};//
  5'd23: data_reg = {part2[3:0], part2[7:4], part1[3:0], part1[7:4]};

  default: data_reg = {4'b0000, 4'b0000, 4'b0000, 4'b0000};		 
  
endcase

	
	
end

endmodule



//reg [18:0 ] addr=19'b0;
//reg [11:0] DATA = 12'b0;
//reg data_cnt = 0;	
//reg vsync_prev;
//
//    reg [15:0] d_latch = {16{1'b0}};
//    reg [18:0] address = {19{1'b0}};
//    reg [18:0] address_next = {19{1'b0}};
//    reg [1:0] wr_hold = {2{1'b0}};
//    
//    reg [11:0] dout_temp;
//    reg we_temp;
//    
//    assign addr_o = address;
//    assign data_o = dout_temp;
//    assign px_ready = we_temp;
//    
//    always@ (posedge pclk)
//        begin
//            if(vsync == 1)
//                begin
//                    address <= {19{1'b0}};
//                    address_next <= {19{1'b0}};
//                    wr_hold <= {2{1'b0}};
//                end
//            else
//                begin
//                    dout_temp <= {d_latch[15:12],d_latch[10:7],d_latch[4:1]};
//                    address <= address_next;
//                    we_temp <= wr_hold[1];
//                    wr_hold <= {wr_hold[0], (href && !wr_hold[0])};
//                    d_latch <= {d_latch [7:0], camera_i};
//                    
//                    if(wr_hold[1] == 1)
//                        begin
//                            address_next <= address_next+1;
//                        end
//                end
//        end
//        
//endmodule
//
	   
	
//always @ (posedge pclk)
//	begin	
//		if(addr == 19'd307199)		
//			begin
//				addr <= 0;
//				data_cnt <= 0;
//			end
//		
//		if(data_cnt == 0)		//RGB444 0x1 {4'b0, r[3:0]}, {g[3:0], b[3:0]}
//			begin
//			DATA[11:8] <= camera_i[3:0]; 
//			addr <= addr + 1; 
//			end
//		else if(data_cnt == 1)
//			begin
//				DATA[7:4] <= camera_i[7:4];
//				DATA[3:0] <= camera_i[3:0];		
//			end	  
//		data_cnt <= data_cnt + 1;	  
//
//	end
//
//assign data_o = DATA;  	  
//assign addr_o = addr;		




//endmodule
		  
