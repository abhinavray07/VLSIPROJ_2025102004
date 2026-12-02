* Abhinav Ray 2025102004 - Baseline Cin-S7
.include TSMC_180nm.txt
.include baseline_extracted.inc
.include cla4_cmos.inc
.global Gnd
VSUP vdd 0 1.8
VA0 a0 0 1.8
VB0 b0 0 0
VA1 a1 0 1.8
VB1 b1 0 0
VA2 a2 0 1.8
VB2 b2 0 0
VA3 a3 0 1.8
VB3 b3 0 0
VA4 a4 0 1.8
VB4 b4 0 0
VA5 a5 0 1.8
VB5 b5 0 0
VA6 a6 0 1.8
VB6 b6 0 0
VA7 a7 0 1.8
VB7 b7 0 0
VCIN cin 0 PWL(0 0 5n 0 5.05n 1.8 10n 1.8)
X8 a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin s0 s1 s2 s3 s4 s5 s6 s7 cout vdd 0 baseline8_layout
XLOAD0 s0 load0 vdd 0 INV params: WN=0.90u WP=1.80u L=0.18u
XLOAD1 s1 load1 vdd 0 INV params: WN=0.90u WP=1.80u L=0.18u
XLOAD2 s2 load2 vdd 0 INV params: WN=0.90u WP=1.80u L=0.18u
XLOAD3 s3 load3 vdd 0 INV params: WN=0.90u WP=1.80u L=0.18u
XLOAD4 s4 load4 vdd 0 INV params: WN=0.90u WP=1.80u L=0.18u
XLOAD5 s5 load5 vdd 0 INV params: WN=0.90u WP=1.80u L=0.18u
XLOAD6 s6 load6 vdd 0 INV params: WN=0.90u WP=1.80u L=0.18u
XLOAD7 s7 load7 vdd 0 INV params: WN=0.90u WP=1.80u L=0.18u
XLOADC cout loadc vdd 0 INV params: WN=0.90u WP=1.80u L=0.18u
.tran 5p 10n
.measure tran tpd_s7 TRIG v(cin) VAL=0.9 RISE=1 TD=4.9n TARG v(s7) VAL=0.9 FALL=1 TD=4.9n
.measure tran s7_before FIND v(s7) AT=4n
.measure tran s7_after FIND v(s7) AT=9n
.measure tran cout_before FIND v(cout) AT=4n
.measure tran cout_after FIND v(cout) AT=9n
.control
set hcopydevtype=svg
run
set curplottitle=Abhinav-Ray-2025102004-2.4a-Baseline-Cin-S7
hardcopy baseline_direct.svg v(cin) v(s7)+2
let supply_current_uA = -i(vsup)*1e6
set curplottitle=Abhinav-Ray-2025102004-2.4a-Baseline-Current-uA
hardcopy baseline_direct_supply_current.svg supply_current_uA
wrdata baseline_direct.dat v(cin) v(s7) v(cout)
wrdata baseline_direct_supply_current.dat supply_current_uA
quit
.endc
.end
