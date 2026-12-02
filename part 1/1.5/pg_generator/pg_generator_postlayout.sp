* Static-CMOS propagate/generate generator
.include pg_generator_mapped.inc
* Abhinav-Ray-2025102004-pg-generator
*
* P = A XOR B
* G = A AND B
*
* Selected sizing reuses the characterized gate baselines:
*   XOR input inverter: Wn=0.90um, Wp=1.80um
*   XOR core devices:  W=1.80um
*   AND NAND2:         Wn=0.90um, Wp=1.80um
*   AND output inverter: Wn=0.90um, Wp=1.80um
*   All channel lengths: L=0.18um

.include ../technology/TSMC_180nm.txt
.global VDD GND

.param VDDVAL=1.8
.param LCH=0.18u
.param WNINV=0.90u
.param WPINV=1.80u
.param WXOR=1.80u
.param WNANDN=0.90u
.param WNANDP=1.80u

VDD_SRC VDD GND {VDDVAL}

* A and B exercise all four input combinations:
* 00 -> 01 -> 11 -> 10 -> 00
VA A GND PULSE(0 {VDDVAL} 1n 100p 100p 39.9n 80n)
VB B GND PULSE(0 {VDDVAL} 5n 100p 100p 9.9n 20n)

* ---------------- Propagate: P = A XOR B ----------------
* Complementary input generation.

* XOR pull-up: A'B + AB'.

* XOR pull-down: AB + A'B'.

* ---------------- Generate: G = A AND B ----------------
* NAND2: parallel PMOS pull-up, series NMOS pull-down.

* Inverter restores the NAND node to the AND output G.

C_LOAD_P P GND 10f
C_LOAD_G G GND 10f

.tran 10p 100n

* P transitions on every A/B change. G transitions when both inputs are 1.
.measure tran P_RISE TRIG V(P) VAL=0.18 RISE=1 TARG V(P) VAL=1.62 RISE=1
.measure tran P_FALL TRIG V(P) VAL=1.62 FALL=1 TARG V(P) VAL=0.18 FALL=1
.measure tran G_RISE TRIG V(G) VAL=0.18 RISE=1 TARG V(G) VAL=1.62 RISE=1
.measure tran G_FALL TRIG V(G) VAL=1.62 FALL=1 TARG V(G) VAL=0.18 FALL=1
.measure tran PAVG AVG par('-V(VDD)*I(VDD_SRC)') FROM=20n TO=100n
* Stable-time truth checks: 00, 10, 11, and 01.
.measure tran P_AT_00 FIND V(P) AT=0.5n
.measure tran G_AT_00 FIND V(G) AT=0.5n
.measure tran P_AT_10 FIND V(P) AT=2n
.measure tran G_AT_10 FIND V(G) AT=2n
.measure tran P_AT_11 FIND V(P) AT=10n
.measure tran G_AT_11 FIND V(G) AT=10n
.measure tran P_AT_01 FIND V(P) AT=46n
.measure tran G_AT_01 FIND V(G) AT=46n

.end
