* Abhinav Ray 2025102004 - Part 1.11 - switching_power
.include TSMC_180nm.txt
.include registered_cla4_extracted.inc
VSUP vdd 0 1.8
VCLK clk 0 PULSE(0 1.8 1950p 100p 100p 1650p 3500p)
XREG a0 a1 a2 a3 b0 b1 b2 b3 cin clk s0 s1 s2 s3 cout vdd 0 REGISTERED_CLA4
V_a0 a0 0 PWL(0 0
+ 3700p 0 3800p 1.8 21200p 1.8 21300p 0 24700p 0 24800p 1.8 28200p 1.8 28300p 0
+ 31700p 0 31800p 1.8 38700p 1.8 38800p 0 42200p 0 42300p 1.8 49200p 1.8 49300p 0
+ 52700p 0 52800p 1.8 59700p 1.8 59800p 0 63200p 0 63300p 1.8 73700p 1.8 73800p 0
+ 77200p 0 77300p 1.8 84200p 1.8 84300p 0 87700p 0 87800p 1.8 94700p 1.8 94800p 0
+ 98200p 0 98300p 1.8 112200p 1.8 112300p 0 122700p 0 122800p 1.8 126200p 1.8 126300p 0
+ 129700p 0 129800p 1.8 133200p 1.8 133300p 0 136700p 0 136800p 1.8 140200p 1.8 140300p 0
+ 143700p 0 143800p 1.8 150700p 1.8 150800p 0
+ )
V_a1 a1 0 PWL(0 0
+ 3700p 0 3800p 1.8 21200p 1.8 21300p 0 31700p 0 31800p 1.8 38700p 1.8 38800p 0
+ 42200p 0 42300p 1.8 49200p 1.8 49300p 0 52700p 0 52800p 1.8 56200p 1.8 56300p 0
+ 59700p 0 59800p 1.8 63200p 1.8 63300p 0 66700p 0 66800p 1.8 73700p 1.8 73800p 0
+ 77200p 0 77300p 1.8 84200p 1.8 84300p 0 91200p 0 91300p 1.8 115700p 1.8 115800p 0
+ 119200p 0 119300p 1.8 122700p 1.8 122800p 0 133200p 0 133300p 1.8 147200p 1.8 147300p 0
+ 157700p 0 157800p 1.8 164700p 1.8 164800p 0
+ )
V_a2 a2 0 PWL(0 0
+ 3700p 0 3800p 1.8 21200p 1.8 21300p 0 31700p 0 31800p 1.8 38700p 1.8 38800p 0
+ 42200p 0 42300p 1.8 45700p 1.8 45800p 0 52700p 0 52800p 1.8 56200p 1.8 56300p 0
+ 59700p 0 59800p 1.8 73700p 1.8 73800p 0 84200p 0 84300p 1.8 87700p 1.8 87800p 0
+ 94700p 0 94800p 1.8 115700p 1.8 115800p 0 119200p 0 119300p 1.8 133200p 1.8 133300p 0
+ 136700p 0 136800p 1.8 143700p 1.8 143800p 0 157700p 0 157800p 1.8 164700p 1.8 164800p 0
+ )
V_a3 a3 0 PWL(0 0
+ 3700p 0 3800p 1.8 21200p 1.8 21300p 0 38700p 0 38800p 1.8 45700p 1.8 45800p 0
+ 52700p 0 52800p 1.8 56200p 1.8 56300p 0 63200p 0 63300p 1.8 66700p 1.8 66800p 0
+ 70200p 0 70300p 1.8 84200p 1.8 84300p 0 94700p 0 94800p 1.8 101700p 1.8 101800p 0
+ 105200p 0 105300p 1.8 108700p 1.8 108800p 0 115700p 0 115800p 1.8 129700p 1.8 129800p 0
+ 136700p 0 136800p 1.8 140200p 1.8 140300p 0 147200p 0 147300p 1.8 150700p 1.8 150800p 0
+ 154200p 0 154300p 1.8 161200p 1.8 161300p 0
+ )
V_b0 b0 0 PWL(0 0
+ 14200p 0 14300p 1.8 17700p 1.8 17800p 0 21200p 0 21300p 1.8 31700p 1.8 31800p 0
+ 42200p 0 42300p 1.8 49200p 1.8 49300p 0 59700p 0 59800p 1.8 63200p 1.8 63300p 0
+ 73700p 0 73800p 1.8 77200p 1.8 77300p 0 84200p 0 84300p 1.8 87700p 1.8 87800p 0
+ 91200p 0 91300p 1.8 98200p 1.8 98300p 0 122700p 0 122800p 1.8 126200p 1.8 126300p 0
+ 129700p 0 129800p 1.8 147200p 1.8 147300p 0 154200p 0 154300p 1.8 157700p 1.8 157800p 0
+ 161200p 0 161300p 1.8 164700p 1.8 164800p 0
+ )
V_b1 b1 0 PWL(0 0
+ 21200p 0 21300p 1.8 31700p 1.8 31800p 0 42200p 0 42300p 1.8 45700p 1.8 45800p 0
+ 59700p 0 59800p 1.8 70200p 1.8 70300p 0 73700p 0 73800p 1.8 84200p 1.8 84300p 0
+ 87700p 0 87800p 1.8 91200p 1.8 91300p 0 98200p 0 98300p 1.8 101700p 1.8 101800p 0
+ 105200p 0 105300p 1.8 112200p 1.8 112300p 0 122700p 0 122800p 1.8 126200p 1.8 126300p 0
+ 133200p 0 133300p 1.8 157700p 1.8 157800p 0 161200p 0 161300p 1.8 164700p 1.8 164800p 0
+ )
V_b2 b2 0 PWL(0 0
+ 21200p 0 21300p 1.8 31700p 1.8 31800p 0 42200p 0 42300p 1.8 49200p 1.8 49300p 0
+ 59700p 0 59800p 1.8 73700p 1.8 73800p 0 84200p 0 84300p 1.8 87700p 1.8 87800p 0
+ 91200p 0 91300p 1.8 94700p 1.8 94800p 0 98200p 0 98300p 1.8 129700p 1.8 129800p 0
+ 136700p 0 136800p 1.8 140200p 1.8 140300p 0 147200p 0 147300p 1.8 150700p 1.8 150800p 0
+ )
V_b3 b3 0 PWL(0 0
+ 21200p 0 21300p 1.8 45700p 1.8 45800p 0 56200p 0 56300p 1.8 70200p 1.8 70300p 0
+ 73700p 0 73800p 1.8 77200p 1.8 77300p 0 80700p 0 80800p 1.8 87700p 1.8 87800p 0
+ 94700p 0 94800p 1.8 101700p 1.8 101800p 0 119200p 0 119300p 1.8 122700p 1.8 122800p 0
+ 126200p 0 126300p 1.8 129700p 1.8 129800p 0 143700p 0 143800p 1.8 147200p 1.8 147300p 0
+ )
V_cin cin 0 PWL(0 0
+ 7200p 0 7300p 1.8 10700p 1.8 10800p 0 35200p 0 35300p 1.8 38700p 1.8 38800p 0
+ 42200p 0 42300p 1.8 45700p 1.8 45800p 0 52700p 0 52800p 1.8 56200p 1.8 56300p 0
+ 59700p 0 59800p 1.8 70200p 1.8 70300p 0 73700p 0 73800p 1.8 80700p 1.8 80800p 0
+ 87700p 0 87800p 1.8 101700p 1.8 101800p 0 108700p 0 108800p 1.8 119200p 1.8 119300p 0
+ 122700p 0 122800p 1.8 126200p 1.8 126300p 0 129700p 0 129800p 1.8 136700p 1.8 136800p 0
+ 140200p 0 140300p 1.8 143700p 1.8 143800p 0 150700p 0 150800p 1.8 164700p 1.8 164800p 0
+ )
.ic v(xreg.launch_a0/clk_bar)=1.8 v(xreg.launch_a0/m_bar)=1.8 v(xreg.launch_a0/q_bar)=1.8 v(xreg.launch_a0/m)=0 v(xreg.launch_a0/m_in)=0 v(xreg.launch_a0/s_in)=0 v(xreg.ra0)=0
.ic v(xreg.launch_a1/clk_bar)=1.8 v(xreg.launch_a1/m_bar)=1.8 v(xreg.launch_a1/q_bar)=1.8 v(xreg.launch_a1/m)=0 v(xreg.launch_a1/m_in)=0 v(xreg.launch_a1/s_in)=0 v(xreg.ra1)=0
.ic v(xreg.launch_a2/clk_bar)=1.8 v(xreg.launch_a2/m_bar)=1.8 v(xreg.launch_a2/q_bar)=1.8 v(xreg.launch_a2/m)=0 v(xreg.launch_a2/m_in)=0 v(xreg.launch_a2/s_in)=0 v(xreg.ra2)=0
.ic v(xreg.launch_a3/clk_bar)=1.8 v(xreg.launch_a3/m_bar)=1.8 v(xreg.launch_a3/q_bar)=1.8 v(xreg.launch_a3/m)=0 v(xreg.launch_a3/m_in)=0 v(xreg.launch_a3/s_in)=0 v(xreg.ra3)=0
.ic v(xreg.launch_b0/clk_bar)=1.8 v(xreg.launch_b0/m_bar)=1.8 v(xreg.launch_b0/q_bar)=1.8 v(xreg.launch_b0/m)=0 v(xreg.launch_b0/m_in)=0 v(xreg.launch_b0/s_in)=0 v(xreg.rb0)=0
.ic v(xreg.launch_b1/clk_bar)=1.8 v(xreg.launch_b1/m_bar)=1.8 v(xreg.launch_b1/q_bar)=1.8 v(xreg.launch_b1/m)=0 v(xreg.launch_b1/m_in)=0 v(xreg.launch_b1/s_in)=0 v(xreg.rb1)=0
.ic v(xreg.launch_b2/clk_bar)=1.8 v(xreg.launch_b2/m_bar)=1.8 v(xreg.launch_b2/q_bar)=1.8 v(xreg.launch_b2/m)=0 v(xreg.launch_b2/m_in)=0 v(xreg.launch_b2/s_in)=0 v(xreg.rb2)=0
.ic v(xreg.launch_b3/clk_bar)=1.8 v(xreg.launch_b3/m_bar)=1.8 v(xreg.launch_b3/q_bar)=1.8 v(xreg.launch_b3/m)=0 v(xreg.launch_b3/m_in)=0 v(xreg.launch_b3/s_in)=0 v(xreg.rb3)=0
.ic v(xreg.launch_cin/clk_bar)=1.8 v(xreg.launch_cin/m_bar)=1.8 v(xreg.launch_cin/q_bar)=1.8 v(xreg.launch_cin/m)=0 v(xreg.launch_cin/m_in)=0 v(xreg.launch_cin/s_in)=0 v(xreg.rcin)=0
.ic v(xreg.capture_s0/clk_bar)=1.8 v(xreg.capture_s0/m_bar)=1.8 v(xreg.capture_s0/q_bar)=1.8 v(xreg.capture_s0/m)=0 v(xreg.capture_s0/m_in)=0 v(xreg.capture_s0/s_in)=0 v(s0)=0
.ic v(xreg.capture_s1/clk_bar)=1.8 v(xreg.capture_s1/m_bar)=1.8 v(xreg.capture_s1/q_bar)=1.8 v(xreg.capture_s1/m)=0 v(xreg.capture_s1/m_in)=0 v(xreg.capture_s1/s_in)=0 v(s1)=0
.ic v(xreg.capture_s2/clk_bar)=1.8 v(xreg.capture_s2/m_bar)=1.8 v(xreg.capture_s2/q_bar)=1.8 v(xreg.capture_s2/m)=0 v(xreg.capture_s2/m_in)=0 v(xreg.capture_s2/s_in)=0 v(s2)=0
.ic v(xreg.capture_s3/clk_bar)=1.8 v(xreg.capture_s3/m_bar)=1.8 v(xreg.capture_s3/q_bar)=1.8 v(xreg.capture_s3/m)=0 v(xreg.capture_s3/m_in)=0 v(xreg.capture_s3/s_in)=0 v(s3)=0
.ic v(xreg.capture_cout/clk_bar)=1.8 v(xreg.capture_cout/m_bar)=1.8 v(xreg.capture_cout/q_bar)=1.8 v(xreg.capture_cout/m)=0 v(xreg.capture_cout/m_in)=0 v(xreg.capture_cout/s_in)=0 v(cout)=0
.tran 15p 173600p 0 15p uic
* Proxy node: its numeric voltage is the instantaneous VDD power in watts.
B_power p_draw 0 V = {-V(vdd)*I(VSUP)}
.measure tran pavg AVG v(p_draw) FROM=2000p TO=170000p
.measure tran energy INTEG v(p_draw) FROM=2000p TO=170000p
.end
