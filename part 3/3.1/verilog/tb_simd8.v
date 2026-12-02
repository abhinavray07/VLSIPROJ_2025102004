`timescale 1ns/1ps

module tb_simd8;
    reg [7:0] A, B;
    reg       Cin, SIMD_MODE;
    wire [7:0] Sum;
    wire       Cout;

    integer a_i, b_i, cin_i, mode_i;
    integer errors;
    reg [8:0] expected;

    simd_adder8_comb dut (
        .A(A), .B(B), .Cin(Cin), .SIMD_MODE(SIMD_MODE),
        .Sum(Sum), .Cout(Cout)
    );

    initial begin
        $dumpfile("tb_simd8.vcd");
        $dumpvars(0, tb_simd8);
        errors = 0;

        // Exhaustive verification of both modes and all 8-bit operands.
        for (a_i = 0; a_i < 256; a_i = a_i + 1) begin
            for (b_i = 0; b_i < 256; b_i = b_i + 1) begin
                for (cin_i = 0; cin_i < 2; cin_i = cin_i + 1) begin
                    for (mode_i = 0; mode_i < 2; mode_i = mode_i + 1) begin
                        A = a_i;
                        B = b_i;
                        Cin = cin_i;
                        SIMD_MODE = mode_i;
                        #1;

                        if (mode_i == 0)
                            expected = a_i + b_i + cin_i;
                        else begin
                            expected = ((a_i[3:0] + b_i[3:0] + cin_i) & 4'hf) |
                                       (((a_i[7:4] + b_i[7:4]) & 4'hf) << 4);
                            if ((a_i[7:4] + b_i[7:4]) > 15)
                                expected = expected | 9'h100;
                        end

                        if ({Cout, Sum} !== expected) begin
                            $display("ERROR A=%h B=%h Cin=%b Mode=%b got=%h expected=%h",
                                     A, B, Cin, SIMD_MODE, {Cout, Sum}, expected);
                            errors = errors + 1;
                        end
                    end
                end
            end
        end

        if (errors == 0)
            $display("SIMD8 PASS: all 262144 combinations verified");
        else begin
            $display("SIMD8 FAIL: %0d mismatches", errors);
            $fatal(1, "SIMD8 verification failed");
        end
        $finish;
    end
endmodule
