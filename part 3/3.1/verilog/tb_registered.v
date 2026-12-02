`timescale 1ns/1ps

// Directed test for the registered versions.
// The first rising edge captures inputs; the following rising edge
// captures the corresponding combinational result.
module tb_registered;
    reg clk;
    reg [3:0] A4, B4;
    reg       Cin4;
    wire [3:0] Sum4;
    wire       Cout4;

    reg [7:0] A8, B8;
    reg       Cin8, Mode8;
    wire [7:0] Sum8;
    wire       Cout8;

    integer errors;

    cla4_registered u_reg4 (
        .clk(clk), .A(A4), .B(B4), .Cin(Cin4),
        .Sum(Sum4), .Cout(Cout4)
    );

    simd_adder8_registered u_reg8 (
        .clk(clk), .A(A8), .B(B8), .Cin(Cin8), .SIMD_MODE(Mode8),
        .Sum(Sum8), .Cout(Cout8)
    );

    always #5 clk = ~clk;

    task check4;
        input [3:0] a;
        input [3:0] b;
        input       cin;
        input [4:0] expected;
        begin
            A4 = a; B4 = b; Cin4 = cin;
            @(posedge clk); #1;
            @(posedge clk); #1;
            if ({Cout4, Sum4} !== expected) begin
                $display("REG4 ERROR A=%h B=%h Cin=%b got=%h expected=%h",
                         a, b, cin, {Cout4, Sum4}, expected);
                errors = errors + 1;
            end
        end
    endtask

    task check8;
        input [7:0] a;
        input [7:0] b;
        input       cin;
        input       mode;
        input [8:0] expected;
        begin
            A8 = a; B8 = b; Cin8 = cin; Mode8 = mode;
            @(posedge clk); #1;
            @(posedge clk); #1;
            if ({Cout8, Sum8} !== expected) begin
                $display("REG8 ERROR A=%h B=%h Cin=%b Mode=%b got=%h expected=%h",
                         a, b, cin, mode, {Cout8, Sum8}, expected);
                errors = errors + 1;
            end
        end
    endtask

    initial begin
        $dumpfile("tb_registered.vcd");
        $dumpvars(0, tb_registered);
        clk = 1'b0;
        A4 = 0; B4 = 0; Cin4 = 0;
        A8 = 0; B8 = 0; Cin8 = 0; Mode8 = 0;
        errors = 0;

        check4(4'hf, 4'h0, 1'b1, 5'h10);
        check4(4'h7, 4'h8, 1'b0, 5'h0f);
        check8(8'hff, 8'h01, 1'b0, 1'b0, 9'h100);
        check8(8'hff, 8'h01, 1'b0, 1'b1, 9'h0f0);

        if (errors == 0)
            $display("REGISTERED PASS: all directed latency checks verified");
        else begin
            $display("REGISTERED FAIL: %0d mismatches", errors);
            $fatal(1, "Registered verification failed");
        end
        $finish;
    end
endmodule
