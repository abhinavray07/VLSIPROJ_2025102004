* Static-CMOS 4-bit sum generator
.include sum_generator_mapped.inc
* Abhinav-Ray-2025102004-sum-generator
*
* S0 = P0 XOR C0
* S1 = P1 XOR C1
* S2 = P2 XOR C2
* S3 = P3 XOR C3

.include ../technology/TSMC_180nm.txt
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

.end
