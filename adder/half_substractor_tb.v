`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.11.2026 09:22:07
// Design Name: 
// Module Name: half_substractor_tb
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


module half_substractor_tb(

    );
    
    reg a_tb,b_tb;
    wire diff_tb,borrow_tb;
    
    half_substractor dut(a_tb,b_tb,diff_tb,borrow_tb);
    
    initial
        begin
           {a_tb,b_tb} = 0;
        end
        
     initial
         begin
         
            $monitor("the value of a_tb is %b and b_tb is %b,diff_tb is %b ,borrow_tb is %b",a_tb,b_tb,diff_tb,borrow_tb);
            a_tb = 1'b1;
            b_tb = 1'b1;
            
            #1;
            
            a_tb = 1'b0;
            b_tb = 1'b0;
            
            #1;
            
            a_tb = 1'b0;
            b_tb = 1'b1;
            
            #1;
            
            a_tb = 1'b1;
            b_tb = 1'b0;
            
            
           end 
endmodule
