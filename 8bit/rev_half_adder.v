`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.12.2025 13:18:26
// Design Name: 
// Module Name: rev_half_adder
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
module rev_half_adder (
    input  wire A,
    input  wire B,
    output wire Sum,
    output wire Carry,
    output wire G  
);

    wire M, N, O;   

    peres_gate pg (
        .U(A),
        .V(B),
        .W(1'b0),   
        .M(M),      
        .N(N),      
        .O(O)      
    );

    assign Sum   = N;
    assign Carry = O;
    assign G = M;

endmodule