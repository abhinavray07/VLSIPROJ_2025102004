`timescale 1ns/1ps

// SIMD-reconfigurable 8-bit adder built from two 4-bit CLAs.
// SIMD_MODE = 0: one 8-bit addition.
// SIMD_MODE = 1: two independent 4-bit additions.
module simd_adder8_comb (
    input  wire [7:0] A,
    input  wire [7:0] B,
    input  wire       Cin,
    input  wire       SIMD_MODE,
    output wire [7:0] Sum,
    output wire       Cout
);
    wire       cout_low;
    wire       cin_high;
    wire       cout_high;

    // In SIMD mode the carry between nibbles is forced to zero.
    assign cin_high = cout_low & ~SIMD_MODE;

    cla4_comb u_low (
        .A(A[3:0]), .B(B[3:0]), .Cin(Cin),
        .Sum(Sum[3:0]), .Cout(cout_low)
    );

    cla4_comb u_high (
        .A(A[7:4]), .B(B[7:4]), .Cin(cin_high),
        .Sum(Sum[7:4]), .Cout(cout_high)
    );

    assign Cout = cout_high;
endmodule

// Optional registered SIMD datapath.
module simd_adder8_registered (
    input  wire       clk,
    input  wire [7:0] A,
    input  wire [7:0] B,
    input  wire       Cin,
    input  wire       SIMD_MODE,
    output reg  [7:0] Sum,
    output reg        Cout
);
    reg [7:0] A_reg, B_reg;
    reg       Cin_reg, mode_reg;
    wire [7:0] Sum_comb;
    wire       Cout_comb;

    simd_adder8_comb u_simd_comb (
        .A(A_reg), .B(B_reg), .Cin(Cin_reg), .SIMD_MODE(mode_reg),
        .Sum(Sum_comb), .Cout(Cout_comb)
    );

    always @(posedge clk) begin
        A_reg <= A;
        B_reg <= B;
        Cin_reg <= Cin;
        mode_reg <= SIMD_MODE;
        Sum <= Sum_comb;
        Cout <= Cout_comb;
    end
endmodule
