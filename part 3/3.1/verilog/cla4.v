`timescale 1ns/1ps

// Combinational 4-bit carry-lookahead adder.
// Bit 0 is the least-significant bit.
module cla4_comb (
    input  wire [3:0] A,
    input  wire [3:0] B,
    input  wire       Cin,
    output wire [3:0] Sum,
    output wire       Cout
);
    wire [3:0] p;
    wire [3:0] g;
    wire c1, c2, c3, c4;

    assign p = A ^ B;
    assign g = A & B;

    // Fully expanded carry-lookahead equations.
    assign c1 = g[0] |
                (p[0] & Cin);

    assign c2 = g[1] |
                (p[1] & g[0]) |
                (p[1] & p[0] & Cin);

    assign c3 = g[2] |
                (p[2] & g[1]) |
                (p[2] & p[1] & g[0]) |
                (p[2] & p[1] & p[0] & Cin);

    assign c4 = g[3] |
                (p[3] & g[2]) |
                (p[3] & p[2] & g[1]) |
                (p[3] & p[2] & p[1] & g[0]) |
                (p[3] & p[2] & p[1] & p[0] & Cin);

    assign Sum[0] = p[0] ^ Cin;
    assign Sum[1] = p[1] ^ c1;
    assign Sum[2] = p[2] ^ c2;
    assign Sum[3] = p[3] ^ c3;
    assign Cout   = c4;
endmodule

// Registered architecture: input registers, combinational CLA, output registers.
// Outputs correspond to the inputs captured on the previous rising edge.
module cla4_registered (
    input  wire       clk,
    input  wire [3:0] A,
    input  wire [3:0] B,
    input  wire       Cin,
    output reg  [3:0] Sum,
    output reg        Cout
);
    reg  [3:0] A_reg, B_reg;
    reg        Cin_reg;
    wire [3:0] Sum_comb;
    wire       Cout_comb;

    cla4_comb u_cla4_comb (
        .A(A_reg), .B(B_reg), .Cin(Cin_reg),
        .Sum(Sum_comb), .Cout(Cout_comb)
    );

    always @(posedge clk) begin
        A_reg <= A;
        B_reg <= B;
        Cin_reg <= Cin;
        Sum <= Sum_comb;
        Cout <= Cout_comb;
    end
endmodule
