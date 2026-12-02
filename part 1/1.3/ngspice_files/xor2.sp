* 2-input static CMOS XOR gate for the 180 nm project technology.
* Y = A XOR B = A'B + AB'

.include TSMC_180nm.txt
.global VDD GND

VDD_SRC VDD GND 1.8
VA A GND PULSE(0 1.8 1n 100p 100p 39.9n 80n)
VB B GND PULSE(0 1.8 5n 100p 100p 9.9n 20n)

* Input inverters generate complementary inputs.
M_IA A_BAR A GND GND CMOSN W=0.90u L=0.18u AS=0.405p PD=2.7u AD=0.405p PS=2.7u
M_IP A_BAR A VDD VDD CMOSP W=1.80u L=0.18u AS=0.810p PD=4.5u AD=0.810p PS=4.5u
M_IB B_BAR B GND GND CMOSN W=0.90u L=0.18u AS=0.405p PD=2.7u AD=0.405p PS=2.7u
M_JP B_BAR B VDD VDD CMOSP W=1.80u L=0.18u AS=0.810p PD=4.5u AD=0.810p PS=4.5u

* Static CMOS XOR pull-up: A'B + AB'.
M_PA1 Y A_BAR X1 VDD CMOSP W=1.80u L=0.18u AS=0.810p PD=4.5u AD=0.810p PS=4.5u
M_PB1 X1 B VDD VDD CMOSP W=1.80u L=0.18u AS=0.810p PD=4.5u AD=0.810p PS=4.5u
M_PA2 Y A X2 VDD CMOSP W=1.80u L=0.18u AS=0.810p PD=4.5u AD=0.810p PS=4.5u
M_PB2 X2 B_BAR VDD VDD CMOSP W=1.80u L=0.18u AS=0.810p PD=4.5u AD=0.810p PS=4.5u

* Static CMOS XOR pull-down: AB + A'B'.
M_NA1 Y A N1 GND CMOSN W=1.80u L=0.18u AS=0.810p PD=4.5u AD=0.810p PS=4.5u
M_NB1 N1 B GND GND CMOSN W=1.80u L=0.18u AS=0.810p PD=4.5u AD=0.810p PS=4.5u
M_NA2 Y A_BAR N2 GND CMOSN W=1.80u L=0.18u AS=0.810p PD=4.5u AD=0.810p PS=4.5u
M_NB2 N2 B_BAR GND GND CMOSN W=1.80u L=0.18u AS=0.810p PD=4.5u AD=0.810p PS=4.5u

C_LOAD Y GND 10f

.tran 10p 100n
.measure tran TPLH_B TRIG V(B) VAL=0.9 FALL=1 TARG V(Y) VAL=0.9 RISE=2
.measure tran TPHL_B TRIG V(B) VAL=0.9 RISE=2 TARG V(Y) VAL=0.9 FALL=2
.measure tran TRISE TRIG V(Y) VAL=0.18 RISE=1 TARG V(Y) VAL=1.62 RISE=1
.measure tran TFALL TRIG V(Y) VAL=1.62 FALL=1 TARG V(Y) VAL=0.18 FALL=1
.measure tran PAVG AVG par('-V(VDD)*I(VDD_SRC)') FROM=20n TO=100n

.control
set filetype=ascii
* Interactive plot title: set curplottitle=Abhinav-Ray-2025102004-xor2
run
* Display offsets only: actual node voltages and measurements remain physical.
* Bottom trace has no offset; each following trace is shifted up by 2 V.
set curplottitle=Abhinav-Ray-2025102004-xor2-prelayout-stacked
set hcopydevtype=svg
hardcopy output/xor2-prelayout_stacked.svg v(a) v(b)+2 v(y)+4
plot v(a) v(b)+2 v(y)+4
.endc

.end
