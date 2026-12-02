* Extracted AND2 versus the same 1.8 V, 10 fF stimulus as and2.sp.
.include ../technology/TSMC_180nm.txt
.include and2.spice
VDD_SRC VDD 0 1.8
VA A 0 PULSE(0 1.8 1n 100p 100p 39.9n 80n)
VB B 0 PULSE(0 1.8 5n 100p 100p 9.9n 20n)
XAND VDD 0 A B Y and2
C_LOAD Y 0 10f
.tran 10p 100n
.measure tran TPHL_B TRIG V(B) VAL=0.9 FALL=1 TARG V(Y) VAL=0.9 FALL=1
.measure tran TPLH_B TRIG V(B) VAL=0.9 RISE=2 TARG V(Y) VAL=0.9 RISE=2
.measure tran TRISE TRIG V(Y) VAL=0.18 RISE=1 TARG V(Y) VAL=1.62 RISE=1
.measure tran TFALL TRIG V(Y) VAL=1.62 FALL=1 TARG V(Y) VAL=0.18 FALL=1
.measure tran PAVG AVG par('-V(VDD)*I(VDD_SRC)') FROM=20n TO=100n
.measure tran Y_00 FIND V(Y) AT=0.5n
.measure tran Y_11 FIND V(Y) AT=10n
.measure tran Y_10 FIND V(Y) AT=50n
.measure tran Y_01 FIND V(Y) AT=70n
.end
