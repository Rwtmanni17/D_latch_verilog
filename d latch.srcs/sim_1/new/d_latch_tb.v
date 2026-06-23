`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 22.06.2026 16:56:37
// Design Name: 
// Module Name: d_latch_tb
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


module d_latch_tb(

    );
    reg enb,rst,d_in;
    wire q,qbar;
    
    d_latch dut(enb,rst,d_in,q,qbar);
    
    initial
    begin
    {enb,rst,d_in} = 0;
    end
    
    always #5 enb = ~enb;
    
    initial begin
    $monitor("time is %0t,the value of d_in is %b ,value of rst is %b,enb is %b,q is %b ,qbar is %b",$time,d_in,rst,enb,q,qbar);
    
    /*rst = 1;
    #15;
    rst = 0;
    #5;
    d_in = 1;
    #10;
    d_in = 0;*/
    
    rst = 1;
#15 rst = 0;

#2  d_in = 1;
#10 d_in = 0;
#10 d_in = 1;

#20;
$finish;
    end
    
endmodule
