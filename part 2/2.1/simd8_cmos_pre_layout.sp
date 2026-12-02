* Part II.1 — transistor-level pre-layout 8-bit SIMD adder
* Built from two transistor-level CLA4 blocks and a CMOS carry gate.
* SIMD_MODE=0: carry propagates from the low CLA to the high CLA.
* SIMD_MODE=1: carry is blocked between the two 4-bit CLA blocks.

.include TSMC_180nm.txt
.include cla4_cmos.inc

.global VDD 0
.param VDDVAL=1.8

VDD_SRC VDD 0 {VDDVAL}

* A = 0x0F, B = 0x01, Cin = 0.
* This vector deliberately creates a low-nibble carry so the two modes differ:
*   mode 0 -> 0x10, mode 1 -> 0x00.
VA0 A0 0 {VDDVAL}
VA1 A1 0 {VDDVAL}
VA2 A2 0 {VDDVAL}
VA3 A3 0 {VDDVAL}
VA4 A4 0 0
VA5 A5 0 0
VA6 A6 0 0
VA7 A7 0 0

VB0 B0 0 {VDDVAL}
VB1 B1 0 0
VB2 B2 0 0
VB3 B3 0 0
VB4 B4 0 0
VB5 B5 0 0
VB6 B6 0 0
VB7 B7 0 0

VCIN CIN 0 0
* First mode 0, then mode 1, then mode 0 again.
V_MODE SIMD_MODE 0 PWL(0 0 19.5n 0 20n {VDDVAL} 39.5n {VDDVAL} 40n 0)

* Explicit CMOS carry-gating cell: cin_high = cout_low AND NOT(SIMD_MODE).
XMODE_INV SIMD_MODE SIMD_MODE_BAR VDD 0 INV
XCARRY_GATE COUT_LOW SIMD_MODE_BAR CIN_HIGH VDD 0 AND2

* Two 4-bit transistor-level CLA blocks.
XLOW  A0 A1 A2 A3 B0 B1 B2 B3 CIN      S0 S1 S2 S3 COUT_LOW  VDD 0 CLA4
XHIGH A4 A5 A6 A7 B4 B5 B6 B7 CIN_HIGH S4 S5 S6 S7 COUT_HIGH VDD 0 CLA4

* Assignment-style inverter loads on every visible sum and carry output.
XL0 S0 L0 VDD 0 INV params: WN=0.90u WP=1.80u L=0.18u
XL1 S1 L1 VDD 0 INV params: WN=0.90u WP=1.80u L=0.18u
XL2 S2 L2 VDD 0 INV params: WN=0.90u WP=1.80u L=0.18u
XL3 S3 L3 VDD 0 INV params: WN=0.90u WP=1.80u L=0.18u
XL4 S4 L4 VDD 0 INV params: WN=0.90u WP=1.80u L=0.18u
XL5 S5 L5 VDD 0 INV params: WN=0.90u WP=1.80u L=0.18u
XL6 S6 L6 VDD 0 INV params: WN=0.90u WP=1.80u L=0.18u
XL7 S7 L7 VDD 0 INV params: WN=0.90u WP=1.80u L=0.18u
XLC COUT_HIGH LC VDD 0 INV params: WN=0.90u WP=1.80u L=0.18u

.tran 5p 50n

* Check the mode-dependent high-nibble result after settling.
.measure tran MODE0_S4 FIND V(S4) AT=10n
.measure tran MODE0_S7 FIND V(S7) AT=10n
.measure tran MODE0_COUT FIND V(COUT_HIGH) AT=10n
.measure tran MODE1_S4 FIND V(S4) AT=30n
.measure tran MODE1_S7 FIND V(S7) AT=30n
.measure tran MODE1_COUT FIND V(COUT_HIGH) AT=30n
.measure tran MODE0B_S4 FIND V(S4) AT=45n
.measure tran MODE0B_S7 FIND V(S7) AT=45n

.control
set filetype=ascii
run
write ngspice_output/simd8_cmos_pre_layout.raw v(S0) v(S1) v(S2) v(S3) v(S4) v(S5) v(S6) v(S7) v(COUT_LOW) v(COUT_HIGH) v(SIMD_MODE)
wrdata ngspice_output/simd8_cmos_pre_layout.csv v(SIMD_MODE) v(S4) v(S7) v(COUT_LOW) v(COUT_HIGH)
set curplottitle=Part-II.1-SIMD-CMOS-pre-layout
set hcopydevtype=svg
hardcopy ngspice_output/simd8_cmos_pre_layout.svg v(SIMD_MODE) v(S4)+2 v(S7)+4 v(COUT_HIGH)+6
.endc

.end
