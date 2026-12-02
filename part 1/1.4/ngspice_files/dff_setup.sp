* Static CMOS master-slave positive-edge-triggered DFF.
* Storage uses transmission gates and static inverter feedback.

.include TSMC_180nm.txt
.global VDD GND

VDD_SRC VDD GND 1.8
VCLK CLK GND PULSE(0 1.8 5n 100p 100p 9.9n 20n)
.param DATA_RISE=4.9n
VDATA D GND PULSE(0 1.8 {DATA_RISE} 100p 100p 19.9n 40n)

* Complementary clock.
M_CI CLK_BAR CLK GND GND CMOSN W=0.90u L=0.18u AS=0.405p AD=0.405p PS=2.7u PD=2.7u
M_CIP CLK_BAR CLK VDD VDD CMOSP W=1.80u L=0.18u AS=0.810p AD=0.810p PS=4.5u PD=4.5u

* Master latch: transparent when CLK=0.
M_MI_N M_IN CLK_BAR D GND CMOSN W=0.90u L=0.18u AS=0.405p AD=0.405p PS=2.7u PD=2.7u
M_MI_P M_IN CLK D VDD CMOSP W=1.80u L=0.18u AS=0.810p AD=0.810p PS=4.5u PD=4.5u
M_M1 M_BAR M_IN GND GND CMOSN W=0.90u L=0.18u AS=0.405p AD=0.405p PS=2.7u PD=2.7u
M_M1P M_BAR M_IN VDD VDD CMOSP W=1.80u L=0.18u AS=0.810p AD=0.810p PS=4.5u PD=4.5u
M_M2 M M_BAR GND GND CMOSN W=0.90u L=0.18u AS=0.405p AD=0.405p PS=2.7u PD=2.7u
M_M2P M M_BAR VDD VDD CMOSP W=1.80u L=0.18u AS=0.810p AD=0.810p PS=4.5u PD=4.5u
M_MF_N M_IN CLK M GND CMOSN W=0.90u L=0.18u AS=0.405p AD=0.405p PS=2.7u PD=2.7u
M_MF_P M_IN CLK_BAR M VDD CMOSP W=1.80u L=0.18u AS=0.810p AD=0.810p PS=4.5u PD=4.5u

* Slave latch: transparent when CLK=1.
M_SI_N S_IN CLK M GND CMOSN W=0.90u L=0.18u AS=0.405p AD=0.405p PS=2.7u PD=2.7u
M_SI_P S_IN CLK_BAR M VDD CMOSP W=1.80u L=0.18u AS=0.810p AD=0.810p PS=4.5u PD=4.5u
M_S1 Q_BAR S_IN GND GND CMOSN W=1.80u L=0.18u AS=0.810p AD=0.810p PS=4.5u PD=4.5u
M_S1P Q_BAR S_IN VDD VDD CMOSP W=3.60u L=0.18u AS=1.620p AD=1.620p PS=8.1u PD=8.1u
M_S2 Q Q_BAR GND GND CMOSN W=1.80u L=0.18u AS=0.810p AD=0.810p PS=4.5u PD=4.5u
M_S2P Q Q_BAR VDD VDD CMOSP W=3.60u L=0.18u AS=1.620p AD=1.620p PS=8.1u PD=8.1u
M_SF_N S_IN CLK_BAR Q GND CMOSN W=0.90u L=0.18u AS=0.405p AD=0.405p PS=2.7u PD=2.7u
M_SF_P S_IN CLK Q VDD CMOSP W=1.80u L=0.18u AS=0.810p AD=0.810p PS=4.5u PD=4.5u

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

.control
set filetype=ascii
* Change DATA_RISE to 3n, 4n, 4.5n, 4.8n, and 4.9n for setup sweep.
* Interactive plot title: set curplottitle=Abhinav-Ray-2025102004-dff-setup
run
* Display offsets only: actual node voltages and measurements remain physical.
* Bottom trace has no offset; each following trace is shifted up by 2 V.
set curplottitle=Abhinav-Ray-2025102004-dff-setup-prelayout-stacked
set hcopydevtype=svg
hardcopy output/dff-setup-prelayout_stacked.svg v(clk) v(d)+2 v(q)+4 xlimit 4n 7n
plot v(clk) v(d)+2 v(q)+4 xlimit 4n 7n
.endc

.end
