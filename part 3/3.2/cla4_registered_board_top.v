`timescale 1ns/1ps

module cla4_registered_board_top (
    input  wire       clk,
    input  wire [8:0] sw,
    output wire [4:0] led
);
    cla4_registered adder (
        .clk(clk),
        .A(sw[3:0]),
        .B(sw[7:4]),
        .Cin(sw[8]),
        .Sum(led[3:0]),
        .Cout(led[4])
    );
endmodule
