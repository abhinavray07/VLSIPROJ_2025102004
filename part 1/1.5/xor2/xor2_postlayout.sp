* 2-input static CMOS XOR gate for the 180 nm project technology.
.include xor2_mapped.inc
* Y = A XOR B = A'B + AB'

.include ../technology/TSMC_180nm.txt
.global VDD GND

VDD_SRC VDD GND 1.8
VA A GND PULSE(0 1.8 1n 100p 100p 39.9n 80n)
VB B GND PULSE(0 1.8 5n 100p 100p 9.9n 20n)

* Input inverters generate complementary inputs.

* Static CMOS XOR pull-up: A'B + AB'.

* Static CMOS XOR pull-down: AB + A'B'.

C_LOAD Y GND 10f

.tran 10p 100n
.measure tran TPLH_B TRIG V(B) VAL=0.9 FALL=1 TARG V(Y) VAL=0.9 RISE=2
.measure tran TPHL_B TRIG V(B) VAL=0.9 RISE=2 TARG V(Y) VAL=0.9 FALL=2
.measure tran TRISE TRIG V(Y) VAL=0.18 RISE=1 TARG V(Y) VAL=1.62 RISE=1
.measure tran TFALL TRIG V(Y) VAL=1.62 FALL=1 TARG V(Y) VAL=0.18 FALL=1
.measure tran PAVG AVG par('-V(VDD)*I(VDD_SRC)') FROM=20n TO=100n

.end
