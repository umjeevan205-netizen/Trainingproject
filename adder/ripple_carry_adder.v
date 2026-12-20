`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.11.2026 09:24:59
// Design Name: 
// Module Name: ripple_carry_adder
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


module ripple_carry_adder(input [3:0]a_rca,
                          input [3:0]b_rca,
                          input cin,
                          output [3:0]sum_rca,
                          output carry_rca

    );
    wire w1,w2,w3;
    
    FULL_ADDER fa1(a_rca[0],b_rca[0],cin,sum_rca[0],w1);
    FULL_ADDER fa2(a_rca[1],b_rca[1],w1,sum_rca[1],w2);
    FULL_ADDER fa3(a_rca[2],b_rca[2],w2,sum_rca[2],w3);
    FULL_ADDER fa4(a_rca[3],b_rca[3],w3,sum_rca[3],carry_rca);
    
endmodule
