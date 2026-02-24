`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.12.2025 13:27:50
// Design Name: 
// Module Name: peres_gate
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


module peres_gate (
    input  wire U,
    input  wire V,
    input  wire W,
    output wire M,
    output wire N,
    output wire O
);
    assign M = U;
    assign N = U ^ V;
    assign O = (U & V) ^ W;
    endmodule
