* Part II.1 extracted physical SIMD demonstration
* Vector 0x0F + 0x01: mode 0 -> 0x10; mode 1 -> 0x00.
.include TSMC_180nm.txt
.include layout/simd8_extracted.inc
.global Gnd

VSUP vdd 0 1.8
VA0 a0 0 1.8
VA1 a1 0 1.8
VA2 a2 0 1.8
VA3 a3 0 1.8
VA4 a4 0 0
VA5 a5 0 0
VA6 a6 0 0
VA7 a7 0 0
VB0 b0 0 1.8
VB1 b1 0 0
VB2 b2 0 0
VB3 b3 0 0
VB4 b4 0 0
VB5 b5 0 0
VB6 b6 0 0
VB7 b7 0 0
VCIN cin 0 0
VMODE simd_mode 0 PWL(0 0 19.5n 0 20n 1.8 39.5n 1.8 40n 0)
X8 a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin simd_mode
+ s0 s1 s2 s3 s4 s5 s6 s7 cout vdd 0 simd8_layout

* 20lambda/10lambda inverter load on all sum outputs.
XL0 s0 load0 vdd 0 INV
XL1 s1 load1 vdd 0 INV
XL2 s2 load2 vdd 0 INV
XL3 s3 load3 vdd 0 INV
XL4 s4 load4 vdd 0 INV
XL5 s5 load5 vdd 0 INV
XL6 s6 load6 vdd 0 INV
XL7 s7 load7 vdd 0 INV
.include cla4_cmos.inc

.tran 10p 50n
.measure tran mode0_s4 FIND v(s4) AT=10n
.measure tran mode1_s4 FIND v(s4) AT=30n
.measure tran mode0b_s4 FIND v(s4) AT=45n
.measure tran mode0_cout FIND v(cout) AT=10n
.measure tran mode1_cout FIND v(cout) AT=30n

.control
set filetype=ascii
run
write ngspice_output/simd8_post_layout.raw v(simd_mode) v(s4) v(s7) v(cout)
set curplottitle=Part-II.1-SIMD-post-layout
set hcopydevtype=svg
hardcopy ngspice_output/simd8_post_layout.svg v(simd_mode) v(s4)+2 v(s7)+4 v(cout)+6
.endc
.end
