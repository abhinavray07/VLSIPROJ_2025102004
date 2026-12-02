`timescale 1ns/1ps

module simd8_registered_board_top (
    input  wire        clk,
    input  wire [15:0] sw,
    input  wire [1:0]  btn,
    output wire [8:0]  led
);
    simd_adder8_registered adder (
        .clk(clk),
        .A(sw[7:0]),
        .B(sw[15:8]),
        .Cin(btn[0]),
        .SIMD_MODE(btn[1]),
        .Sum(led[7:0]),
        .Cout(led[8])
    );
endmodule
