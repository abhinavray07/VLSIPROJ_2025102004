* Static-CMOS 4-bit carry-lookahead generator
* Abhinav-Ray-2025102004-carry-generator
*
* c1 = g0 + p0*cin
* c2 = g1 + p1*g0 + p1*p0*cin
* c3 = g2 + p2*g1 + p2*p1*g0 + p2*p1*p0*cin
* c4 = g3 + p3*g2 + p3*p2*g1 + p3*p2*p1*g0
*      + p3*p2*p1*p0*cin

.include TSMC_180nm.txt
.global VDD GND

.param VDDVAL=1.8
.param WBASE=1.80u
.param WPBASE=2*WBASE
.param LCH=0.18u

VDD_SRC VDD GND {VDDVAL}

* Focused carry propagation: P_i=1 and G_i=0 for all bits,
* corresponding to A=1111, B=0000. Thus C1..C4 must follow Cin.
V_P0 P0 GND DC 1.8
V_P1 P1 GND DC 1.8
V_P2 P2 GND DC 1.8
V_P3 P3 GND DC 1.8
V_G0 G0 GND DC 0
V_G1 G1 GND DC 0
V_G2 G2 GND DC 0
V_G3 G3 GND DC 0
V_CIN CIN GND PULSE(0 1.8 5n 100p 100p 9.9n 20n)

* Reusable static-CMOS cells.
.subckt INV IN OUT VDD GND params: WN={WBASE} WP={WPBASE} L={LCH}
MNI OUT IN GND GND CMOSN W={WN} L={L} AS={0.45*WN*L} AD={0.45*WN*L} PS={2*(WN+L)} PD={2*(WN+L)}
MPI OUT IN VDD VDD CMOSP W={WP} L={L} AS={0.45*WP*L} AD={0.45*WP*L} PS={2*(WP+L)} PD={2*(WP+L)}
.ends INV

.subckt NAND2 A B OUT VDD GND params: WN={WBASE} WP={WPBASE} L={LCH}
MPA OUT A VDD VDD CMOSP W={WP} L={L} AS={0.45*WP*L} AD={0.45*WP*L} PS={2*(WP+L)} PD={2*(WP+L)}
MPB OUT B VDD VDD CMOSP W={WP} L={L} AS={0.45*WP*L} AD={0.45*WP*L} PS={2*(WP+L)} PD={2*(WP+L)}
MNA OUT A X GND CMOSN W={WN} L={L} AS={0.45*WN*L} AD={0.45*WN*L} PS={2*(WN+L)} PD={2*(WN+L)}
MNB X B GND GND CMOSN W={WN} L={L} AS={0.45*WN*L} AD={0.45*WN*L} PS={2*(WN+L)} PD={2*(WN+L)}
.ends NAND2

.subckt AND2 A B OUT VDD GND params: WN={WBASE} WP={WPBASE} L={LCH}
XN A B N VDD GND NAND2 params: WN={WN} WP={WP} L={L}
XI N OUT VDD GND INV params: WN={WN} WP={WP} L={L}
.ends AND2

.subckt OR2 A B OUT VDD GND params: WN={WBASE} WP={WPBASE} L={LCH}
* OR(A,B) = NAND(INV(A), INV(B)); this avoids a custom NOR polarity error.
XIA A AB VDD GND INV params: WN={WN} WP={WP} L={L}
XIB B BB VDD GND INV params: WN={WN} WP={WP} L={L}
XN AB BB OUT VDD GND NAND2 params: WN={WN} WP={WP} L={L}
.ends OR2

* c1 = g0 + p0*cin
X11 P0 CIN T10 VDD GND AND2 params: WN={WBASE} WP={WPBASE} L={LCH}
X12 G0 T10 C1 VDD GND OR2 params: WN={WBASE} WP={WPBASE} L={LCH}

* c2 = g1 + p1*g0 + p1*p0*cin
X21 P1 G0 T20 VDD GND AND2 params: WN={WBASE} WP={WPBASE} L={LCH}
X22 P1 P0 T21 VDD GND AND2 params: WN={WBASE} WP={WPBASE} L={LCH}
X23 T21 CIN T22 VDD GND AND2 params: WN={WBASE} WP={WPBASE} L={LCH}
X24 G1 T20 T23 VDD GND OR2 params: WN={WBASE} WP={WPBASE} L={LCH}
X25 T23 T22 C2 VDD GND OR2 params: WN={WBASE} WP={WPBASE} L={LCH}

* c3 = g2 + p2*g1 + p2*p1*g0 + p2*p1*p0*cin
X31 P2 G1 T30 VDD GND AND2 params: WN={WBASE} WP={WPBASE} L={LCH}
X32 P2 P1 T31 VDD GND AND2 params: WN={WBASE} WP={WPBASE} L={LCH}
X33 T31 G0 T32 VDD GND AND2 params: WN={WBASE} WP={WPBASE} L={LCH}
X34 T31 P0 T33 VDD GND AND2 params: WN={WBASE} WP={WPBASE} L={LCH}
X35 T33 CIN T34 VDD GND AND2 params: WN={WBASE} WP={WPBASE} L={LCH}
X36 G2 T30 T35 VDD GND OR2 params: WN={WBASE} WP={WPBASE} L={LCH}
X37 T35 T32 T36 VDD GND OR2 params: WN={WBASE} WP={WPBASE} L={LCH}
X38 T36 T34 C3 VDD GND OR2 params: WN={WBASE} WP={WPBASE} L={LCH}

* c4 = g3 + p3*g2 + p3*p2*g1 + p3*p2*p1*g0
*      + p3*p2*p1*p0*cin
X41 P3 G2 T40 VDD GND AND2 params: WN={WBASE} WP={WPBASE} L={LCH}
X42 P3 P2 T41 VDD GND AND2 params: WN={WBASE} WP={WPBASE} L={LCH}
X43 T41 G1 T42 VDD GND AND2 params: WN={WBASE} WP={WPBASE} L={LCH}
X44 T41 P1 T43 VDD GND AND2 params: WN={WBASE} WP={WPBASE} L={LCH}
X45 T43 G0 T44 VDD GND AND2 params: WN={WBASE} WP={WPBASE} L={LCH}
X46 T43 P0 T45 VDD GND AND2 params: WN={WBASE} WP={WPBASE} L={LCH}
X47 T45 CIN T46 VDD GND AND2 params: WN={WBASE} WP={WPBASE} L={LCH}
X48 G3 T40 T47 VDD GND OR2 params: WN={WBASE} WP={WPBASE} L={LCH}
X49 T47 T42 T48 VDD GND OR2 params: WN={WBASE} WP={WPBASE} L={LCH}
X410 T48 T44 T49 VDD GND OR2 params: WN={WBASE} WP={WPBASE} L={LCH}
X411 T49 T46 C4 VDD GND OR2 params: WN={WBASE} WP={WPBASE} L={LCH}

C1_LOAD C1 GND 10f
C2_LOAD C2 GND 10f
C3_LOAD C3 GND 10f
C4_LOAD C4 GND 10f

.tran 10p 45n
.measure tran C1_LOW FIND V(C1) AT=2n
.measure tran C2_LOW FIND V(C2) AT=2n
.measure tran C3_LOW FIND V(C3) AT=2n
.measure tran C4_LOW FIND V(C4) AT=2n
.measure tran C1_HIGH FIND V(C1) AT=10n
.measure tran C2_HIGH FIND V(C2) AT=10n
.measure tran C3_HIGH FIND V(C3) AT=10n
.measure tran C4_HIGH FIND V(C4) AT=10n
.measure tran C1_RETURN FIND V(C1) AT=20n
.measure tran C2_RETURN FIND V(C2) AT=20n
.measure tran C3_RETURN FIND V(C3) AT=20n
.measure tran C4_RETURN FIND V(C4) AT=20n
.measure tran C4_TPLH TRIG V(CIN) VAL=0.9 RISE=1 TARG V(C4) VAL=0.9 RISE=1
.measure tran C4_TPHL TRIG V(CIN) VAL=0.9 FALL=1 TARG V(C4) VAL=0.9 FALL=1

.control
set filetype=ascii
run
set curplottitle=Abhinav-Ray-2025102004-carry-cin-propagation
set hcopydevtype=svg
hardcopy output/carry-cin-propagation.svg v(cin) v(c1)+2 v(c2)+4 v(c3)+6 v(c4)+8
.endc

.end
