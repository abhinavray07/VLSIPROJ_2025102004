`timescale 1ns/1ps

// Scope demonstration of the same registered CLA used by the LED build.
// SW8 XORs the repeating Cin stimulus; leave SW8 off for the capture.
module cla4_scope_top (
    input  wire       clk,
    input  wire [8:0] sw,
    output wire [4:0] led,
    output wire [3:0] scope
);
    reg [15:0] divider = 16'd0;
    always @(posedge clk)
        divider <= divider + 16'd1;

    wire cin = divider[12] ^ sw[8];
    wire [3:0] sum;
    wire cout;
    cla4_registered adder (
        .clk(clk), .A(sw[3:0]), .B(sw[7:4]), .Cin(cin),
        .Sum(sum), .Cout(cout)
    );

    assign led   = {cout, sum};
    assign scope = {clk, sum[3], cout, cin};
endmodule
