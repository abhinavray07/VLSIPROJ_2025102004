* Static CMOS master-slave positive-edge-triggered DFF.
.include dff_static_mapped.inc
* Storage uses transmission gates and static inverter feedback.

.include ../technology/TSMC_180nm.txt
.global VDD GND

VDD_SRC VDD GND 1.8
VCLK CLK GND PULSE(0 1.8 5n 100p 100p 9.9n 20n)
VDATA D GND PULSE(0 1.8 1n 100p 100p 19.9n 40n)

* Complementary clock.

* Master latch: transparent when CLK=0.

* Slave latch: transparent when CLK=1.

C_LOAD Q GND 10f

* Define the intended power-up storage state for clean transient measurements.
.ic V(Q)=0 V(Q_BAR)=1 V(M)=0 V(M_BAR)=1 V(S_IN)=0 V(M_IN)=0 V(CLK_BAR)=1

.tran 10p 100n uic

* First active clock edge captures D=1 and should make Q rise.
.measure tran TCQ_RISE TRIG V(CLK) VAL=0.9 RISE=1 TARG V(Q) VAL=0.9 RISE=1
* Third active edge captures D=0 and should make Q fall.
.measure tran TCQ_FALL TRIG V(CLK) VAL=0.9 RISE=2 TARG V(Q) VAL=0.9 FALL=1
.measure tran TRISE TRIG V(Q) VAL=0.18 RISE=1 TARG V(Q) VAL=1.62 RISE=1
.measure tran TFALL TRIG V(Q) VAL=1.62 FALL=1 TD=20n TARG V(Q) VAL=0.18 FALL=1 TD=20n
.measure tran PAVG AVG par('-V(VDD)*I(VDD_SRC)') FROM=20n TO=100n

.end
