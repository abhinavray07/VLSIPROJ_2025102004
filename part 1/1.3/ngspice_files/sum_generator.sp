* Static-CMOS 4-bit sum generator
* Abhinav-Ray-2025102004-sum-generator
*
* S0 = P0 XOR C0
* S1 = P1 XOR C1
* S2 = P2 XOR C2
* S3 = P3 XOR C3

.include TSMC_180nm.txt
.global VDD GND

.param VDDVAL=1.8
.param WXOR=1.80u
.param WNINV=0.90u
.param WPINV=1.80u
.param LCH=0.18u

VDD_SRC VDD GND {VDDVAL}

* Propagate and carry signals exercise all four XOR cells.
VP0 P0 GND PULSE(0 1.8 1n 100p 100p 19.9n 40n)
VC0 C0 GND PULSE(0 1.8 5n 100p 100p 19.9n 40n)
VP1 P1 GND PULSE(0 1.8 2n 100p 100p 19.9n 40n)
VC1 C1 GND PULSE(0 1.8 6n 100p 100p 19.9n 40n)
VP2 P2 GND PULSE(0 1.8 3n 100p 100p 19.9n 40n)
VC2 C2 GND PULSE(0 1.8 7n 100p 100p 19.9n 40n)
VP3 P3 GND PULSE(0 1.8 4n 100p 100p 19.9n 40n)
VC3 C3 GND PULSE(0 1.8 8n 100p 100p 19.9n 40n)

.subckt INV IN OUT VDD GND params: WN={WNINV} WP={WPINV} L={LCH}
MNI OUT IN GND GND CMOSN W={WN} L={L} AS={0.45*WN*L} AD={0.45*WN*L} PS={2*(WN+L)} PD={2*(WN+L)}
MPI OUT IN VDD VDD CMOSP W={WP} L={L} AS={0.45*WP*L} AD={0.45*WP*L} PS={2*(WP+L)} PD={2*(WP+L)}
.ends INV

.subckt XOR2 A B Y VDD GND params: WX={WXOR} WNI={WNINV} WPI={WPINV} L={LCH}
* Complementary inputs.
XIA A AB VDD GND INV params: WN={WNI} WP={WPI} L={L}
XIB B BB VDD GND INV params: WN={WNI} WP={WPI} L={L}

* Pull-up: A'B + AB'.
MPA1 Y AB X1 VDD CMOSP W={WX} L={L} AS={0.45*WX*L} AD={0.45*WX*L} PS={2*(WX+L)} PD={2*(WX+L)}
MPB1 X1 B VDD VDD CMOSP W={WX} L={L} AS={0.45*WX*L} AD={0.45*WX*L} PS={2*(WX+L)} PD={2*(WX+L)}
MPA2 Y A X2 VDD CMOSP W={WX} L={L} AS={0.45*WX*L} AD={0.45*WX*L} PS={2*(WX+L)} PD={2*(WX+L)}
MPB2 X2 BB VDD VDD CMOSP W={WX} L={L} AS={0.45*WX*L} AD={0.45*WX*L} PS={2*(WX+L)} PD={2*(WX+L)}

* Pull-down: AB + A'B'.
MNA1 Y A N1 GND CMOSN W={WX} L={L} AS={0.45*WX*L} AD={0.45*WX*L} PS={2*(WX+L)} PD={2*(WX+L)}
MNB1 N1 B GND GND CMOSN W={WX} L={L} AS={0.45*WX*L} AD={0.45*WX*L} PS={2*(WX+L)} PD={2*(WX+L)}
MNA2 Y AB N2 GND CMOSN W={WX} L={L} AS={0.45*WX*L} AD={0.45*WX*L} PS={2*(WX+L)} PD={2*(WX+L)}
MNB2 N2 BB GND GND CMOSN W={WX} L={L} AS={0.45*WX*L} AD={0.45*WX*L} PS={2*(WX+L)} PD={2*(WX+L)}
.ends XOR2

X0 P0 C0 S0 VDD GND XOR2 params: WX={WXOR} WNI={WNINV} WPI={WPINV} L={LCH}
X1 P1 C1 S1 VDD GND XOR2 params: WX={WXOR} WNI={WNINV} WPI={WPINV} L={LCH}
X2 P2 C2 S2 VDD GND XOR2 params: WX={WXOR} WNI={WNINV} WPI={WPINV} L={LCH}
X3 P3 C3 S3 VDD GND XOR2 params: WX={WXOR} WNI={WNINV} WPI={WPINV} L={LCH}

CS0 S0 GND 10f
CS1 S1 GND 10f
CS2 S2 GND 10f
CS3 S3 GND 10f

.tran 10p 100n
.measure tran S0_RISE TRIG V(S0) VAL=0.18 RISE=1 TARG V(S0) VAL=1.62 RISE=1
.measure tran S0_FALL TRIG V(S0) VAL=1.62 FALL=1 TARG V(S0) VAL=0.18 FALL=1
.measure tran S3_RISE TRIG V(S3) VAL=0.18 RISE=1 TARG V(S3) VAL=1.62 RISE=1
.measure tran S3_FALL TRIG V(S3) VAL=1.62 FALL=1 TARG V(S3) VAL=0.18 FALL=1
.measure tran PAVG AVG par('-V(VDD)*I(VDD_SRC)') FROM=20n TO=100n
* Additional steady checks for the middle XOR cells (requirement 1.3).
* 4.5 ns: P1=P2=1, C1=C2=0 -> S1=S2=1.
* 10 ns: P1=P2=C1=C2=1 -> S1=S2=0.
* 24 ns: P1=P2=0, C1=C2=1 -> S1=S2=1.
* 30 ns: P1=P2=C1=C2=0 -> S1=S2=0.
.measure tran S1_AT_4P5N FIND V(S1) AT=4.5n
.measure tran S2_AT_4P5N FIND V(S2) AT=4.5n
.measure tran S1_AT_10N FIND V(S1) AT=10n
.measure tran S2_AT_10N FIND V(S2) AT=10n
.measure tran S1_AT_24N FIND V(S1) AT=24n
.measure tran S2_AT_24N FIND V(S2) AT=24n
.measure tran S1_AT_30N FIND V(S1) AT=30n
.measure tran S2_AT_30N FIND V(S2) AT=30n

.control
set filetype=ascii
run
* Width sweep used for optimization:
* foreach w 0.90u 1.80u 2.70u 3.60u
*   alterparam WXOR=$w
*   reset
*   run
*   meas tran SW_S3_RISE TRIG v(S3) VAL=0.18 RISE=1 TARG v(S3) VAL=1.62 RISE=1
*   meas tran SW_S3_FALL TRIG v(S3) VAL=1.62 FALL=1 TARG v(S3) VAL=0.18 FALL=1
*   echo WXOR=$w S3_RISE=$&SW_S3_RISE S3_FALL=$&SW_S3_FALL
* end
* Interactive plot title:
* set curplottitle=Abhinav-Ray-2025102004-sum-generator
* plot v(p0) v(c0) v(s0) v(p3) v(c3) v(s3)
* Display offsets only: actual node voltages and measurements remain physical.
* Bottom trace has no offset; each following trace is shifted up by 2 V.
set curplottitle=Abhinav-Ray-2025102004-sum-generator-prelayout-stacked
set hcopydevtype=svg
hardcopy output/sum-generator-prelayout_stacked.svg v(p0) v(c0)+2 v(s0)+4 v(p3)+6 v(c3)+8 v(s3)+10
plot v(p0) v(c0)+2 v(s0)+4 v(p3)+6 v(c3)+8 v(s3)+10
.endc

.end
