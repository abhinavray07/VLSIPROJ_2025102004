* Post-layout CMOS inverter: extracted devices and parasitic capacitances.
* Uses the retained MAGIC extraction in inverter.spice, whose devices
* are mapped to the supplied TSMC CMOSN/CMOSP models.
.include ../technology/TSMC_180nm.txt
.include inverter.spice
VDD_SRC VDD 0 1.8
VIN IN 0 PULSE(0 1.8 5n 100p 100p 9.9n 20n)
XINV VDD 0 IN OUT inverter
C_LOAD OUT 0 10f
.tran 10p 100n
.measure tran TPHL TRIG V(IN) VAL=0.9 RISE=1 TARG V(OUT) VAL=0.9 FALL=1
.measure tran TPLH TRIG V(IN) VAL=0.9 FALL=1 TARG V(OUT) VAL=0.9 RISE=1
.measure tran TRISE TRIG V(OUT) VAL=0.18 RISE=1 TARG V(OUT) VAL=1.62 RISE=1
.measure tran TFALL TRIG V(OUT) VAL=1.62 FALL=1 TARG V(OUT) VAL=0.18 FALL=1
.measure tran PAVG AVG par('-V(VDD)*I(VDD_SRC)') FROM=20n TO=100n
.end
