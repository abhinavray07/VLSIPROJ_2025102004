* sweep_m0_b2_down: post-layout SIMD, 20lambda/10lambda inverter loads
.include ../TSMC_180nm.txt
.include ../../2.1/layout/simd8_extracted.inc
.include ../../2.1/cla4_cmos.inc
.global Gnd
VSUP vdd 0 1.8
VMODE simd_mode 0 0.0
Va0 a0 0 1.8
Va1 a1 0 1.8
Va2 a2 0 1.8
Va3 a3 0 1.8
Va4 a4 0 1.8
Va5 a5 0 1.8
Va6 a6 0 1.8
Va7 a7 0 1.8
Vb0 b0 0 0.0
Vb1 b1 0 0.0
Vb2 b2 0 PWL(0 1.8 5n 1.8 5.05n 0.0 10n 0.0)
Vb3 b3 0 0.0
Vb4 b4 0 0.0
Vb5 b5 0 0.0
Vb6 b6 0 0.0
Vb7 b7 0 0.0
Vcin cin 0 0.0
X8 a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin simd_mode s0 s1 s2 s3 s4 s5 s6 s7 cout vdd 0 simd8_layout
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
.measure tran tpd_s2 TRIG v(b2) VAL=0.9 FALL=1 TD=4.9n TARG v(s2) VAL=0.9 RISE=1 TD=4.9n
.measure tran tpd_s3 TRIG v(b2) VAL=0.9 FALL=1 TD=4.9n TARG v(s3) VAL=0.9 RISE=1 TD=4.9n
.measure tran tpd_s4 TRIG v(b2) VAL=0.9 FALL=1 TD=4.9n TARG v(s4) VAL=0.9 RISE=1 TD=4.9n
.measure tran tpd_s5 TRIG v(b2) VAL=0.9 FALL=1 TD=4.9n TARG v(s5) VAL=0.9 RISE=1 TD=4.9n
.measure tran tpd_s6 TRIG v(b2) VAL=0.9 FALL=1 TD=4.9n TARG v(s6) VAL=0.9 RISE=1 TD=4.9n
.measure tran tpd_s7 TRIG v(b2) VAL=0.9 FALL=1 TD=4.9n TARG v(s7) VAL=0.9 RISE=1 TD=4.9n
.measure tran tpd_cout TRIG v(b2) VAL=0.9 FALL=1 TD=4.9n TARG v(cout) VAL=0.9 FALL=1 TD=4.9n
.measure tran s7_before FIND v(s7) AT=4n
.measure tran s7_after FIND v(s7) AT=9n
.control
set hcopydevtype=svg
run
hardcopy mode0_worst.svg v(b2) v(s7)+2
wrdata mode0_worst.dat v(b2) v(s7)
quit
.endc
.end
