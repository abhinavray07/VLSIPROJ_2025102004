* Abhinav Ray 2025102004 - SIMD-Mode1 10-Cycle-Power
.include TSMC_180nm.txt
.include simd8_extracted.inc
.include cla4_cmos.inc
.global Gnd
VSUP vdd 0 1.8
VMODE simd_mode 0 1.8
Va0 a0 0 PWL(0 1.8)
Vb0 b0 0 PWL(0 0.0)
Va1 a1 0 PWL(0 1.8)
Vb1 b1 0 PWL(0 0.0)
Va2 a2 0 PWL(0 1.8)
Vb2 b2 0 PWL(0 0.0)
Va3 a3 0 PWL(0 1.8)
Vb3 b3 0 PWL(0 0.0)
Va4 a4 0 PWL(0 1.8)
Vb4 b4 0 PWL(0 0.0)
Va5 a5 0 PWL(0 1.8)
Vb5 b5 0 PWL(0 0.0)
Va6 a6 0 PWL(0 1.8)
Vb6 b6 0 PWL(0 0.0)
Va7 a7 0 PWL(0 1.8)
Vb7 b7 0 PWL(0 0.0)
Vcin cin 0 PWL(0 0.0 2.651257n 0.0 2.701257n 1.8 5.302514n 1.8 5.352514n 0.0 7.953771n 0.0 8.003771n 1.8 10.605028n 1.8 10.655028n 0.0 13.256285n 0.0 13.306285n 1.8 15.907542n 1.8 15.957542n 0.0 18.558799n 0.0 18.608799n 1.8 21.210056n 1.8 21.260056n 0.0 23.861313n 0.0 23.911313n 1.8 26.512570n 1.8 26.562570n 0.0 29.163827n 0.0 29.213827n 1.8)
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
.tran 10p 31.815084n
.measure tran avg_i_source AVG i(VSUP) FROM=5.302514n TO=31.815084n
.measure tran charge_source INTEG i(VSUP) FROM=5.302514n TO=31.815084n
.control
set hcopydevtype=svg
set wr_singlescale
run
let supply_current_mA = -i(vsup)*1e3
set curplottitle=Abhinav-Ray-2025102004-2.4b-SIMD-Mode1-Supply-Current
hardcopy simd_mode1_current.svg supply_current_mA
wrdata simd_mode1_current.dat supply_current_mA
set curplottitle=Abhinav-Ray-2025102004-2.4b-SIMD-Mode1-Switching
hardcopy simd_mode1_switching.svg v(cin) v(s7)+2
wrdata simd_mode1_logic.dat v(s0) v(s1) v(s2) v(s3) v(s4) v(s5) v(s6) v(s7) v(cout)
quit
.endc
.end
