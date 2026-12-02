* CMOS inverter baseline for the 180 nm project technology.

.include TSMC_180nm.txt

.param VDDVAL=1.8
.param CLOAD=10f

.global VDD GND

VDD_SRC VDD GND 1.8
VIN IN GND PULSE(0 1.8 5n 100p 100p 9.9n 20n)

* Baseline static CMOS inverter:
* L = 2 lambda = 0.18 um, WN = 10 lambda, WP = 20 lambda.
M_N OUT IN GND GND CMOSN W=0.90u L=0.18u
+ AS=0.405p PD=2.7u AD=0.405p PS=2.7u
M_P OUT IN VDD VDD CMOSP W=1.80u L=0.18u
+ AS=0.810p PD=4.5u AD=0.810p PS=4.5u

C_LOAD OUT GND 10f

.tran 10p 100n

.measure tran TPHL TRIG V(IN) VAL=0.9 RISE=1 TARG V(OUT) VAL=0.9 FALL=1
.measure tran TPLH TRIG V(IN) VAL=0.9 FALL=1 TARG V(OUT) VAL=0.9 RISE=1
.measure tran TRISE TRIG V(OUT) VAL=0.18 RISE=1 TARG V(OUT) VAL=1.62 RISE=1
.measure tran TFALL TRIG V(OUT) VAL=1.62 FALL=1 TARG V(OUT) VAL=0.18 FALL=1
.measure tran PAVG AVG par('-V(VDD)*I(VDD_SRC)') FROM=20n TO=100n

.control
set filetype=ascii
* Windows ngspice-46 batch mode crashes on curplottitle; use this line
* interactively before plotting: set curplottitle=Abhinav-Ray-2025102004-inverter
run
* Display offsets only: actual node voltages and measurements remain physical.
* Bottom trace has no offset; each following trace is shifted up by 2 V.
set curplottitle=Abhinav-Ray-2025102004-inverter-prelayout-stacked
set hcopydevtype=svg
hardcopy output/inverter-prelayout_stacked.svg v(in) v(out)+2
plot v(in) v(out)+2
.endc

.end
