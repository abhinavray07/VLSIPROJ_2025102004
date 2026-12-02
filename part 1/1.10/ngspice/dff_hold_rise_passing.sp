* 1.10 post-layout DFF hold, D rise, offset 32 ps
.include TSMC_180nm.txt
.include dff_static_mapped.inc
.global VDD GND
VSUP VDD 0 1.8
V_CLK CLK 0 PULSE(0 1.8 1950p 100p 100p 2900p 6000p)
V_D D 0 PWL(0 1.8 6450p 1.8 6550p 0 7982p 0 8082p 1.8)
C_LOAD Q 0 10f
.ic V(Q)=0 V(Q_BAR)=1.8 V(M)=0 V(M_BAR)=1.8 V(S_IN)=0 V(M_IN)=0 V(CLK_BAR)=1.8
.tran 2p 10.9n 0 2p uic
.measure tran tcq TRIG v(clk) VAL=0.9 TD=7.5n RISE=1 TARG v(q) VAL=0.9 TD=7.5n FALL=1
.measure tran qbefore FIND v(q) AT=7.5n
.measure tran qmin MIN v(q) FROM=9.5n TO=10.7n
.measure tran qmax MAX v(q) FROM=9.5n TO=10.7n
.end
