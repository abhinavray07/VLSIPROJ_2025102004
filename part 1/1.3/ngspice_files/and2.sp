* 2-input static CMOS AND gate for the 180 nm project technology.
* Implementation: CMOS NAND2 followed by the verified CMOS inverter.

.include TSMC_180nm.txt
.global VDD GND

VDD_SRC VDD GND 1.8

* A and B exercise all four input combinations.
VA A GND PULSE(0 1.8 1n 100p 100p 39.9n 80n)
VB B GND PULSE(0 1.8 5n 100p 100p 9.9n 20n)

* NAND2: parallel PMOS pull-up, series NMOS pull-down.
M_PA N1 A VDD VDD CMOSP W=1.80u L=0.18u AS=0.810p PD=4.5u AD=0.810p PS=4.5u
M_PB N1 B VDD VDD CMOSP W=1.80u L=0.18u AS=0.810p PD=4.5u AD=0.810p PS=4.5u
M_NA N1 A N2 GND CMOSN W=0.90u L=0.18u AS=0.405p PD=2.7u AD=0.405p PS=2.7u
M_NB N2 B GND GND CMOSN W=0.90u L=0.18u AS=0.405p PD=2.7u AD=0.405p PS=2.7u

* Inverter restores the NAND output to a full-swing AND output.
M_NI Y N1 GND GND CMOSN W=0.90u L=0.18u AS=0.405p PD=2.7u AD=0.405p PS=2.7u
M_PI Y N1 VDD VDD CMOSP W=1.80u L=0.18u AS=0.810p PD=4.5u AD=0.810p PS=4.5u

C_LOAD Y GND 10f

.tran 10p 100n

* B transitions while A=1 exercise the AND output directly.
.measure tran TPHL_B TRIG V(B) VAL=0.9 FALL=1 TARG V(Y) VAL=0.9 FALL=1
.measure tran TPLH_B TRIG V(B) VAL=0.9 RISE=2 TARG V(Y) VAL=0.9 RISE=2
.measure tran TRISE TRIG V(Y) VAL=0.18 RISE=1 TARG V(Y) VAL=1.62 RISE=1
.measure tran TFALL TRIG V(Y) VAL=1.62 FALL=1 TARG V(Y) VAL=0.18 FALL=1
.measure tran PAVG AVG par('-V(VDD)*I(VDD_SRC)') FROM=20n TO=100n

.control
set filetype=ascii
* Use this interactively before plotting:
* set curplottitle=Abhinav-Ray-2025102004-and2
run
* Display offsets only: actual node voltages and measurements remain physical.
* Bottom trace has no offset; each following trace is shifted up by 2 V.
set curplottitle=Abhinav-Ray-2025102004-and2-prelayout-stacked
set hcopydevtype=svg
hardcopy output/and2-prelayout_stacked.svg v(a) v(b)+2 v(y)+4
plot v(a) v(b)+2 v(y)+4
.endc

.end
