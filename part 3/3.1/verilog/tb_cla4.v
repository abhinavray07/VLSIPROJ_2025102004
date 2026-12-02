`timescale 1ns/1ps

module tb_cla4;
    reg [3:0] A, B;
    reg       Cin;
    wire [3:0] Sum;
    wire       Cout;

    integer a_i, b_i, cin_i;
    integer errors;
    reg [4:0] expected;

    cla4_comb dut (
        .A(A), .B(B), .Cin(Cin), .Sum(Sum), .Cout(Cout)
    );

    initial begin
        $dumpfile("tb_cla4.vcd");
        $dumpvars(0, tb_cla4);
        errors = 0;

        for (a_i = 0; a_i < 16; a_i = a_i + 1) begin
            for (b_i = 0; b_i < 16; b_i = b_i + 1) begin
                for (cin_i = 0; cin_i < 2; cin_i = cin_i + 1) begin
                    A = a_i;
                    B = b_i;
                    Cin = cin_i;
                    #1;
                    expected = a_i + b_i + cin_i;
                    if ({Cout, Sum} !== expected) begin
                        $display("ERROR A=%h B=%h Cin=%b got=%h expected=%h",
                                 A, B, Cin, {Cout, Sum}, expected);
                        errors = errors + 1;
                    end
                end
            end
        end

        if (errors == 0)
            $display("CLA4 PASS: all 512 combinations verified");
        else begin
            $display("CLA4 FAIL: %0d mismatches", errors);
            $fatal(1, "CLA4 verification failed");
        end
        $finish;
    end
endmodule
