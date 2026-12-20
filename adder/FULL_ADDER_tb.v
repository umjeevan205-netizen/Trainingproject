`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.11.2026 16:24:21
// Design Name: 
// Module Name: FULL_ADDER_tb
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



module FULL_ADDER_tb(

    );
    
    reg a_tb,b_tb,cin_tb;
    wire sum_tb,carry_tb;
    
    FULL_ADDER dut(a_tb,b_tb,cin_tb,sum_tb,carry_tb);
    
    initial
        begin
           {a_tb,b_tb,cin_tb} = 0;
        end
        
     initial
         begin
         
            $monitor("the value of a_tb is %b and b_tb is %b,cin_tb is %b sum_tb is %b ,carry_tb is %b",a_tb,b_tb,cin_tb,sum_tb,carry_tb);
            a_tb = 1'b1;
            b_tb = 1'b1;
            cin_tb = 1'b1;
            
            #1;
            
            a_tb = 1'b0;
            b_tb = 1'b0;
            cin_tb = 1'b1;
            
            #1;
            
            a_tb = 1'b0;
            b_tb = 1'b1;
            cin_tb = 1'b0;
            
            #1;
            
            a_tb = 1'b0;
            b_tb = 1'b1;
            cin_tb = 1'b1;
            
            #1;
            
            a_tb = 1'b1;
            b_tb = 1'b0;
            cin_tb = 1'b0;
            
            #1;
            
               
            a_tb = 1'b1;
            b_tb = 1'b1;
            cin_tb = 1'b0;
            
           end 
                       
            
endmodule
