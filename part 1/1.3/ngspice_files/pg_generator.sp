* Static-CMOS propagate/generate generator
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

.include TSMC_180nm.txt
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
M_IA A_BAR A GND GND CMOSN W={WNINV} L={LCH} AS=0.405p AD=0.405p PS=2.7u PD=2.7u
M_IP A_BAR A VDD VDD CMOSP W={WPINV} L={LCH} AS=0.810p AD=0.810p PS=4.5u PD=4.5u
M_IB B_BAR B GND GND CMOSN W={WNINV} L={LCH} AS=0.405p AD=0.405p PS=2.7u PD=2.7u
M_JP B_BAR B VDD VDD CMOSP W={WPINV} L={LCH} AS=0.810p AD=0.810p PS=4.5u PD=4.5u

* XOR pull-up: A'B + AB'.
M_PA1 P A_BAR PX1 VDD CMOSP W={WXOR} L={LCH} AS=0.810p AD=0.810p PS=4.5u PD=4.5u
M_PB1 PX1 B VDD VDD CMOSP W={WXOR} L={LCH} AS=0.810p AD=0.810p PS=4.5u PD=4.5u
M_PA2 P A PX2 VDD CMOSP W={WXOR} L={LCH} AS=0.810p AD=0.810p PS=4.5u PD=4.5u
M_PB2 PX2 B_BAR VDD VDD CMOSP W={WXOR} L={LCH} AS=0.810p AD=0.810p PS=4.5u PD=4.5u

* XOR pull-down: AB + A'B'.
M_NA1 P A PN1 GND CMOSN W={WXOR} L={LCH} AS=0.810p AD=0.810p PS=4.5u PD=4.5u
M_NB1 PN1 B GND GND CMOSN W={WXOR} L={LCH} AS=0.810p AD=0.810p PS=4.5u PD=4.5u
M_NA2 P A_BAR PN2 GND CMOSN W={WXOR} L={LCH} AS=0.810p AD=0.810p PS=4.5u PD=4.5u
M_NB2 PN2 B_BAR GND GND CMOSN W={WXOR} L={LCH} AS=0.810p AD=0.810p PS=4.5u PD=4.5u

* ---------------- Generate: G = A AND B ----------------
* NAND2: parallel PMOS pull-up, series NMOS pull-down.
M_GPA GN A VDD VDD CMOSP W={WNANDP} L={LCH} AS=0.810p AD=0.810p PS=4.5u PD=4.5u
M_GPB GN B VDD VDD CMOSP W={WNANDP} L={LCH} AS=0.810p AD=0.810p PS=4.5u PD=4.5u
M_GNA GN A GN_INT GND CMOSN W={WNANDN} L={LCH} AS=0.405p AD=0.405p PS=2.7u PD=2.7u
M_GNB GN_INT B GND GND CMOSN W={WNANDN} L={LCH} AS=0.405p AD=0.405p PS=2.7u PD=2.7u

* Inverter restores the NAND node to the AND output G.
M_GNI G GN GND GND CMOSN W={WNINV} L={LCH} AS=0.405p AD=0.405p PS=2.7u PD=2.7u
M_GPI G GN VDD VDD CMOSP W={WPINV} L={LCH} AS=0.810p AD=0.810p PS=4.5u PD=4.5u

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

.control
set filetype=ascii
run
* Interactive plot title:
* set curplottitle=Abhinav-Ray-2025102004-pg-generator
* plot v(A) v(B) v(P) v(G)
* Display offsets only: actual node voltages and measurements remain physical.
* Bottom trace has no offset; each following trace is shifted up by 2 V.
set curplottitle=Abhinav-Ray-2025102004-pg-generator-prelayout-stacked
set hcopydevtype=svg
hardcopy output/pg-generator-prelayout_stacked.svg v(a) v(b)+2 v(p)+4 v(g)+6
plot v(a) v(b)+2 v(p)+4 v(g)+6
.endc

.end
