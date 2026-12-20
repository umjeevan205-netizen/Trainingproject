`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.11.2026 12:41:47
// Design Name: 
// Module Name: bcd_adder_tb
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


module bcd_adder_tb(

    );
    
    reg [3:0]a_tb,b_tb;
    reg cin;
    wire [3:0]sum_tb;
    wire cout_tb;
    
    bcd_adder dut(a_tb,b_tb,cin,sum_tb,cout_tb);
    
    initial
        begin
         {a_tb,b_tb,cin}=0;
       end
        
        initial 
             begin
             
             $monitor("the value of sum_tb is %d,the value of carry_tb is %d",sum_tb,cout_tb);
             a_tb = 4'b0110;
             b_tb = 4'b0010;
             cin = 1'b1;
             
             end
             
endmodule
