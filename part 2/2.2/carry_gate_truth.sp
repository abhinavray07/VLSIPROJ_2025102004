* Abhinav Ray 2025102004 - 2.2 Carry-Gate Truth Table
.include ../2.1/TSMC_180nm.txt
.include ../2.1/layout/simd8_extracted.inc
.include ../2.1/cla4_cmos.inc
.global Gnd
VSUP vdd 0 1.8
VLOW low_cout 0 PWL(0 0 10n 0 10.05n 1.8 20n 1.8 30n 1.8 30.05n 0 40n 0)
VMODE simd_mode 0 PWL(0 0 20n 0 20.05n 1.8 40n 1.8)
XG simd_mode low_cout cin_high vdd 0 carry_gate
XLOAD cin_high load_out vdd 0 INV params: WN=0.90u WP=1.80u L=0.18u
.tran 10p 40n
.measure tran out_5ns FIND v(cin_high) AT=5n
.measure tran out_15ns FIND v(cin_high) AT=15n
.measure tran out_25ns FIND v(cin_high) AT=25n
.measure tran out_35ns FIND v(cin_high) AT=35n
.control
set hcopydevtype=svg
run
set curplottitle=Abhinav-Ray-2025102004-2.2-Carry-Gate-Truth
hardcopy carry_gate_truth.svg v(cin_high) v(low_cout)+2 v(simd_mode)+4
quit
.endc
.end
