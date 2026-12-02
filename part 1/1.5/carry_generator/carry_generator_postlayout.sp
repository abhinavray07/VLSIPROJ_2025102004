* Static-CMOS 4-bit carry-lookahead generator
.include carry_generator_mapped.inc
* Abhinav-Ray-2025102004-carry-generator
*
* c1 = g0 + p0*cin
* c2 = g1 + p1*g0 + p1*p0*cin
* c3 = g2 + p2*g1 + p2*p1*g0 + p2*p1*p0*cin
* c4 = g3 + p3*g2 + p3*p2*g1 + p3*p2*p1*g0
*      + p3*p2*p1*p0*cin

.include ../technology/TSMC_180nm.txt
.global VDD GND

.param VDDVAL=1.8
.param WBASE=1.80u
.param WPBASE=2*WBASE
.param LCH=0.18u

VDD_SRC VDD GND {VDDVAL}

* Inputs exercise carry generation and propagation.
* p0..p3 and g0..g3 are supplied as logic-level signals.
V_P0 P0 GND PULSE(0 1.8 1n 100p 100p 19.9n 40n)
V_P1 P1 GND PULSE(0 1.8 2n 100p 100p 19.9n 40n)
V_P2 P2 GND PULSE(0 1.8 3n 100p 100p 19.9n 40n)
V_P3 P3 GND PULSE(0 1.8 4n 100p 100p 19.9n 40n)
V_G0 G0 GND PULSE(0 1.8 8n 100p 100p 19.9n 40n)
V_G1 G1 GND PULSE(0 1.8 12n 100p 100p 19.9n 40n)
V_G2 G2 GND PULSE(0 1.8 16n 100p 100p 19.9n 40n)
V_G3 G3 GND PULSE(0 1.8 20n 100p 100p 19.9n 40n)
V_CIN CIN GND PULSE(0 1.8 24n 100p 100p 19.9n 40n)

* Reusable static-CMOS cells.




* c1 = g0 + p0*cin

* c2 = g1 + p1*g0 + p1*p0*cin

* c3 = g2 + p2*g1 + p2*p1*g0 + p2*p1*p0*cin

* c4 = g3 + p3*g2 + p3*p2*g1 + p3*p2*p1*g0
*      + p3*p2*p1*p0*cin

C1_LOAD C1 GND 10f
C2_LOAD C2 GND 10f
C3_LOAD C3 GND 10f
C4_LOAD C4 GND 10f

.tran 10p 100n
.measure tran C4_RISE TRIG V(C4) VAL=0.18 RISE=1 TARG V(C4) VAL=1.62 RISE=1
.measure tran C4_FALL TRIG V(C4) VAL=1.62 FALL=1 TARG V(C4) VAL=0.18 FALL=1
.measure tran C1_RISE TRIG V(C1) VAL=0.18 RISE=1 TARG V(C1) VAL=1.62 RISE=1
.measure tran PAVG AVG par('-V(VDD)*I(VDD_SRC)') FROM=40n TO=100n
* Stable-time functional checks.
.measure tran C1_AT_5N FIND V(C1) AT=5n
.measure tran C4_AT_5N FIND V(C4) AT=5n
.measure tran C1_AT_10N FIND V(C1) AT=10n
.measure tran C4_AT_10N FIND V(C4) AT=10n
.measure tran C1_AT_38N FIND V(C1) AT=38n
.measure tran C4_AT_38N FIND V(C4) AT=38n
.measure tran C1_AT_46N FIND V(C1) AT=46n
.measure tran C4_AT_46N FIND V(C4) AT=46n

.end
