`timescale 1ns/1ps

// Scope demonstration of the same registered SIMD adder used by the LED build.
// BTN0 XORs the repeating Cin stimulus; leave BTN0 released for the capture.
module simd8_scope_top (
    input  wire        clk,
    input  wire [15:0] sw,
    input  wire [1:0]  btn,
    output wire [8:0]  led,
    output wire [3:0]  scope
);
    reg [15:0] divider = 16'd0;
    always @(posedge clk)
        divider <= divider + 16'd1;

    wire cin = divider[12] ^ btn[0];
    wire [7:0] sum;
    wire cout;
    simd_adder8_registered adder (
        .clk(clk), .A(sw[7:0]), .B(sw[15:8]),
        .Cin(cin), .SIMD_MODE(btn[1]), .Sum(sum), .Cout(cout)
    );

    assign led   = {cout, sum};
    assign scope = {clk, sum[7], cout, cin};
endmodule
