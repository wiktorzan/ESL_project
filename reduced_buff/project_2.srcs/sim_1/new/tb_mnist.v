`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07.12.2026 19:50:36
// Design Name: 
// Module Name: tb_mnist
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


`timescale 1ns / 1ps
module tb_mnist;
    reg        sys_clock = 0;
    reg        BTNC = 0, start = 0;
    reg  [4:0] mode = 0;
    reg  [7:0] camera_i = 0;
    reg        href_cam = 0, vsync_cam = 0, pclk = 0;
    reg  [8:0] addr_o_0 = 0;
    wire [11:0] data_o_0;
    wire [11:0] VGA_RGB;
    wire       VGA_HS, VGA_VS, conf_finished, pwdn_cam, reset_cam, sioc, xclk;
    wire [3:0] digit;
    wire       valid;
    wire       siod;
    pullup(siod);

    top_wrapper dut (
        .BTNC(BTNC), .VGA_HS(VGA_HS), .VGA_RGB(VGA_RGB), .VGA_VS(VGA_VS),
        .camera_i(camera_i), .conf_finished(conf_finished),
         .href_cam(href_cam), .mode(mode),
        .pclk(pclk), .pwdn_cam(pwdn_cam), .reset_cam(reset_cam),
        .sioc(sioc), .siod(siod), .sys_clock(sys_clock),
        .valid(valid), .digit(digit), 
//        .start(start),
         .vsync_cam(vsync_cam), .xclk(xclk));

    always #5 sys_clock = ~sys_clock;        // 100 MHz

    initial begin
        #20000;                               // czas na zablokowanie clk_wiz (20 us)
        @(posedge sys_clock);
//        start = 1;
        repeat (20) @(posedge sys_clock);     // długi impuls, na wypadek innego zegara sieci
//        start = 0;
        @(posedge valid);
        $writememh("dump_ram.txt", dut.top_i.roi_capture_0.inst.mem);//tb_mnist/dut/top_i/roi_capture_0/inst/mem
//        @(posedge valid);
//        #1;
//        $display("digit = %0d (oczekiwane 5), czas = %0t", digit, $time);
//        if (digit != 5) $display("BLAD");
//        else            $display("OK");
//        $finish;
    end

//    initial begin
//        #5_000_000;
//        $display("TIMEOUT: brak valid");
//        $finish;
//    end
endmodule