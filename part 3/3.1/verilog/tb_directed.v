`timescale 1ns/1ps

module tb_directed;
    reg [3:0] a4, b4;
    reg       cin4;
    wire [3:0] sum4;
    wire       cout4;
    reg [7:0] a8, b8;
    reg       cin8, mode8;
    wire [7:0] sum8;
    wire       cout8;
    reg clk;
    reg [3:0] ra4, rb4;
    reg rcin4;
    wire [3:0] rsum4;
    wire rcout4;
    integer f;

    cla4_comb u4 (.A(a4), .B(b4), .Cin(cin4), .Sum(sum4), .Cout(cout4));
    simd_adder8_comb u8 (.A(a8), .B(b8), .Cin(cin8), .SIMD_MODE(mode8), .Sum(sum8), .Cout(cout8));
    cla4_registered ur (.clk(clk), .A(ra4), .B(rb4), .Cin(rcin4), .Sum(rsum4), .Cout(rcout4));
    always #5 clk = ~clk;

    task check4;
        input [255:0] label;
        input [3:0] av, bv;
        input cv, expected_cout;
        input [3:0] expected_sum;
        begin
            a4 = av; b4 = bv; cin4 = cv; #1;
            $fwrite(f, "4,%0t,%0s,%h,%h,%b,-,%h,%b,%h,%b\n", $time, label, av, bv, cv, sum4, cout4, expected_sum, expected_cout);
        end
    endtask

    task check8;
        input [255:0] label;
        input [7:0] av, bv;
        input cv, mv, expected_cout;
        input [7:0] expected_sum;
        begin
            a8 = av; b8 = bv; cin8 = cv; mode8 = mv; #1;
            $fwrite(f, "8,%0t,%0s,%h,%h,%b,%b,%h,%b,%h,%b\n", $time, label, av, bv, cv, mv, sum8, cout8, expected_sum, expected_cout);
        end
    endtask

    initial begin
        clk = 0; a4 = 0; b4 = 0; cin4 = 0; a8 = 0; b8 = 0; cin8 = 0; mode8 = 0;
        ra4 = 0; rb4 = 0; rcin4 = 0;
        f = $fopen("output/directed_vectors.csv", "w");
        $fwrite(f, "width,time,label,A,B,Cin,mode,actual_sum,actual_cout,expected_sum,expected_cout\n");
        $dumpfile("output/directed_waveforms.vcd");
        $dumpvars(0, tb_directed);

        check4("no_carry",        4'h3, 4'h4, 1'b0, 1'b0, 4'h7);
        check4("carry_generate",  4'hf, 4'h1, 1'b0, 1'b1, 4'h0);
        check4("carry_propagate", 4'hf, 4'h0, 1'b1, 1'b1, 4'h0);
        check4("cin_contribution",4'h0, 4'h0, 1'b1, 1'b0, 4'h1);
        check4("maximum_addition", 4'hf, 4'hf, 1'b1, 1'b1, 4'hf);
        check8("inter_nibble", 8'h0f, 8'h01, 1'b0, 1'b0, 1'b0, 8'h10);
        check8("carry_blocked",8'h0f, 8'h01, 1'b0, 1'b1, 1'b0, 8'h00);

        // The output at t=5 is from the previous captured inputs; t=15 shows one-cycle latency.
        ra4 = 4'h2; rb4 = 4'h5; rcin4 = 1'b0;
        #9;
        ra4 = 4'hf; rb4 = 4'h1; rcin4 = 1'b0;
        #10;
        $fwrite(f, "R,%0t,registered_one_cycle,%h,%h,%b,-,%h,%b,%h,%b\n", $time, 4'h2, 4'h5, 1'b0, rsum4, rcout4, 4'h7, 1'b0);
        #1;
        $fclose(f);
        $display("DIRECTED PASS: vector CSV and VCD generated");
        $finish;
    end
endmodule
