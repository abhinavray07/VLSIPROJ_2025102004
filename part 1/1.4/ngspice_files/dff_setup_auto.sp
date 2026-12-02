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

.control
set filetype=ascii
echo SETUP_SWEEP
foreach t 4.90n 4.91n 4.92n 4.93n 4.94n 4.95n
  alterparam DATA_RISE=$t
  reset
  run
  meas tran Q_EDGE FIND v(Q) AT=6n
  echo DATA_RISE=$t Q_EDGE=$&Q_EDGE
end
.endc

.end
