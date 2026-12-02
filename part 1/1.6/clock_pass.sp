* Abhinav Ray 2025102004 Part 1.6 registered CLA, period 1350 ps
.include TSMC_180nm.txt
.include registered_cla4.inc
VSUP vdd 0 1.8
VCLK clk 0 PULSE(0 1.8 1950p 100p 100p 575p 1350p)
XREG a0 a1 a2 a3 b0 b1 b2 b3 cin clk s0 s1 s2 s3 cout vdd 0 REGISTERED_CLA4
V_a0 a0 0 PWL(0 0
+ 2625p 0 2725p 1.8 9375p 1.8 9475p 0 10725p 0 10825p 1.8 12075p 1.8 12175p 0
+ 13425p 0 13525p 1.8 16125p 1.8 16225p 0 17475p 0 17575p 1.8 20175p 1.8 20275p 0
+ 21525p 0 21625p 1.8 24225p 1.8 24325p 0 25575p 0 25675p 1.8 29625p 1.8 29725p 0
+ 30975p 0 31075p 1.8 33675p 1.8 33775p 0 35025p 0 35125p 1.8 37725p 1.8 37825p 0
+ 39075p 0 39175p 1.8 44475p 1.8 44575p 0 48525p 0 48625p 1.8 49875p 1.8 49975p 0
+ 51225p 0 51325p 1.8 52575p 1.8 52675p 0 53925p 0 54025p 1.8 55275p 1.8 55375p 0
+ 56625p 0 56725p 1.8 59325p 1.8 59425p 0
+ )
V_a1 a1 0 PWL(0 0
+ 2625p 0 2725p 1.8 9375p 1.8 9475p 0 13425p 0 13525p 1.8 16125p 1.8 16225p 0
+ 17475p 0 17575p 1.8 20175p 1.8 20275p 0 21525p 0 21625p 1.8 22875p 1.8 22975p 0
+ 24225p 0 24325p 1.8 25575p 1.8 25675p 0 26925p 0 27025p 1.8 29625p 1.8 29725p 0
+ 30975p 0 31075p 1.8 33675p 1.8 33775p 0 36375p 0 36475p 1.8 45825p 1.8 45925p 0
+ 47175p 0 47275p 1.8 48525p 1.8 48625p 0 52575p 0 52675p 1.8 57975p 1.8 58075p 0
+ 62025p 0 62125p 1.8 64725p 1.8 64825p 0
+ )
V_a2 a2 0 PWL(0 0
+ 2625p 0 2725p 1.8 9375p 1.8 9475p 0 13425p 0 13525p 1.8 16125p 1.8 16225p 0
+ 17475p 0 17575p 1.8 18825p 1.8 18925p 0 21525p 0 21625p 1.8 22875p 1.8 22975p 0
+ 24225p 0 24325p 1.8 29625p 1.8 29725p 0 33675p 0 33775p 1.8 35025p 1.8 35125p 0
+ 37725p 0 37825p 1.8 45825p 1.8 45925p 0 47175p 0 47275p 1.8 52575p 1.8 52675p 0
+ 53925p 0 54025p 1.8 56625p 1.8 56725p 0 62025p 0 62125p 1.8 64725p 1.8 64825p 0
+ )
V_a3 a3 0 PWL(0 0
+ 2625p 0 2725p 1.8 9375p 1.8 9475p 0 16125p 0 16225p 1.8 18825p 1.8 18925p 0
+ 21525p 0 21625p 1.8 22875p 1.8 22975p 0 25575p 0 25675p 1.8 26925p 1.8 27025p 0
+ 28275p 0 28375p 1.8 33675p 1.8 33775p 0 37725p 0 37825p 1.8 40425p 1.8 40525p 0
+ 41775p 0 41875p 1.8 43125p 1.8 43225p 0 45825p 0 45925p 1.8 51225p 1.8 51325p 0
+ 53925p 0 54025p 1.8 55275p 1.8 55375p 0 57975p 0 58075p 1.8 59325p 1.8 59425p 0
+ 60675p 0 60775p 1.8 63375p 1.8 63475p 0
+ )
V_b0 b0 0 PWL(0 0
+ 6675p 0 6775p 1.8 8025p 1.8 8125p 0 9375p 0 9475p 1.8 13425p 1.8 13525p 0
+ 17475p 0 17575p 1.8 20175p 1.8 20275p 0 24225p 0 24325p 1.8 25575p 1.8 25675p 0
+ 29625p 0 29725p 1.8 30975p 1.8 31075p 0 33675p 0 33775p 1.8 35025p 1.8 35125p 0
+ 36375p 0 36475p 1.8 39075p 1.8 39175p 0 48525p 0 48625p 1.8 49875p 1.8 49975p 0
+ 51225p 0 51325p 1.8 57975p 1.8 58075p 0 60675p 0 60775p 1.8 62025p 1.8 62125p 0
+ 63375p 0 63475p 1.8 64725p 1.8 64825p 0
+ )
V_b1 b1 0 PWL(0 0
+ 9375p 0 9475p 1.8 13425p 1.8 13525p 0 17475p 0 17575p 1.8 18825p 1.8 18925p 0
+ 24225p 0 24325p 1.8 28275p 1.8 28375p 0 29625p 0 29725p 1.8 33675p 1.8 33775p 0
+ 35025p 0 35125p 1.8 36375p 1.8 36475p 0 39075p 0 39175p 1.8 40425p 1.8 40525p 0
+ 41775p 0 41875p 1.8 44475p 1.8 44575p 0 48525p 0 48625p 1.8 49875p 1.8 49975p 0
+ 52575p 0 52675p 1.8 62025p 1.8 62125p 0 63375p 0 63475p 1.8 64725p 1.8 64825p 0
+ )
V_b2 b2 0 PWL(0 0
+ 9375p 0 9475p 1.8 13425p 1.8 13525p 0 17475p 0 17575p 1.8 20175p 1.8 20275p 0
+ 24225p 0 24325p 1.8 29625p 1.8 29725p 0 33675p 0 33775p 1.8 35025p 1.8 35125p 0
+ 36375p 0 36475p 1.8 37725p 1.8 37825p 0 39075p 0 39175p 1.8 51225p 1.8 51325p 0
+ 53925p 0 54025p 1.8 55275p 1.8 55375p 0 57975p 0 58075p 1.8 59325p 1.8 59425p 0
+ )
V_b3 b3 0 PWL(0 0
+ 9375p 0 9475p 1.8 18825p 1.8 18925p 0 22875p 0 22975p 1.8 28275p 1.8 28375p 0
+ 29625p 0 29725p 1.8 30975p 1.8 31075p 0 32325p 0 32425p 1.8 35025p 1.8 35125p 0
+ 37725p 0 37825p 1.8 40425p 1.8 40525p 0 47175p 0 47275p 1.8 48525p 1.8 48625p 0
+ 49875p 0 49975p 1.8 51225p 1.8 51325p 0 56625p 0 56725p 1.8 57975p 1.8 58075p 0
+ )
V_cin cin 0 PWL(0 0
+ 3975p 0 4075p 1.8 5325p 1.8 5425p 0 14775p 0 14875p 1.8 16125p 1.8 16225p 0
+ 17475p 0 17575p 1.8 18825p 1.8 18925p 0 21525p 0 21625p 1.8 22875p 1.8 22975p 0
+ 24225p 0 24325p 1.8 28275p 1.8 28375p 0 29625p 0 29725p 1.8 32325p 1.8 32425p 0
+ 35025p 0 35125p 1.8 40425p 1.8 40525p 0 43125p 0 43225p 1.8 47175p 1.8 47275p 0
+ 48525p 0 48625p 1.8 49875p 1.8 49975p 0 51225p 0 51325p 1.8 53925p 1.8 54025p 0
+ 55275p 0 55375p 1.8 56625p 1.8 56725p 0 59325p 0 59425p 1.8 64725p 1.8 64825p 0
+ )
.ic v(xreg.xin_a0.clk_bar)=1.8 v(xreg.xin_a0.m_bar)=1.8 v(xreg.xin_a0.q_bar)=1.8 v(xreg.xin_a0.m)=0 v(xreg.xin_a0.m_in)=0 v(xreg.xin_a0.s_in)=0 v(xreg.ra0)=0
.ic v(xreg.xin_a1.clk_bar)=1.8 v(xreg.xin_a1.m_bar)=1.8 v(xreg.xin_a1.q_bar)=1.8 v(xreg.xin_a1.m)=0 v(xreg.xin_a1.m_in)=0 v(xreg.xin_a1.s_in)=0 v(xreg.ra1)=0
.ic v(xreg.xin_a2.clk_bar)=1.8 v(xreg.xin_a2.m_bar)=1.8 v(xreg.xin_a2.q_bar)=1.8 v(xreg.xin_a2.m)=0 v(xreg.xin_a2.m_in)=0 v(xreg.xin_a2.s_in)=0 v(xreg.ra2)=0
.ic v(xreg.xin_a3.clk_bar)=1.8 v(xreg.xin_a3.m_bar)=1.8 v(xreg.xin_a3.q_bar)=1.8 v(xreg.xin_a3.m)=0 v(xreg.xin_a3.m_in)=0 v(xreg.xin_a3.s_in)=0 v(xreg.ra3)=0
.ic v(xreg.xin_b0.clk_bar)=1.8 v(xreg.xin_b0.m_bar)=1.8 v(xreg.xin_b0.q_bar)=1.8 v(xreg.xin_b0.m)=0 v(xreg.xin_b0.m_in)=0 v(xreg.xin_b0.s_in)=0 v(xreg.rb0)=0
.ic v(xreg.xin_b1.clk_bar)=1.8 v(xreg.xin_b1.m_bar)=1.8 v(xreg.xin_b1.q_bar)=1.8 v(xreg.xin_b1.m)=0 v(xreg.xin_b1.m_in)=0 v(xreg.xin_b1.s_in)=0 v(xreg.rb1)=0
.ic v(xreg.xin_b2.clk_bar)=1.8 v(xreg.xin_b2.m_bar)=1.8 v(xreg.xin_b2.q_bar)=1.8 v(xreg.xin_b2.m)=0 v(xreg.xin_b2.m_in)=0 v(xreg.xin_b2.s_in)=0 v(xreg.rb2)=0
.ic v(xreg.xin_b3.clk_bar)=1.8 v(xreg.xin_b3.m_bar)=1.8 v(xreg.xin_b3.q_bar)=1.8 v(xreg.xin_b3.m)=0 v(xreg.xin_b3.m_in)=0 v(xreg.xin_b3.s_in)=0 v(xreg.rb3)=0
.ic v(xreg.xin_cin.clk_bar)=1.8 v(xreg.xin_cin.m_bar)=1.8 v(xreg.xin_cin.q_bar)=1.8 v(xreg.xin_cin.m)=0 v(xreg.xin_cin.m_in)=0 v(xreg.xin_cin.s_in)=0 v(xreg.rcin)=0
.ic v(xreg.xout_s0.clk_bar)=1.8 v(xreg.xout_s0.m_bar)=1.8 v(xreg.xout_s0.q_bar)=1.8 v(xreg.xout_s0.m)=0 v(xreg.xout_s0.m_in)=0 v(xreg.xout_s0.s_in)=0 v(s0)=0
.ic v(xreg.xout_s1.clk_bar)=1.8 v(xreg.xout_s1.m_bar)=1.8 v(xreg.xout_s1.q_bar)=1.8 v(xreg.xout_s1.m)=0 v(xreg.xout_s1.m_in)=0 v(xreg.xout_s1.s_in)=0 v(s1)=0
.ic v(xreg.xout_s2.clk_bar)=1.8 v(xreg.xout_s2.m_bar)=1.8 v(xreg.xout_s2.q_bar)=1.8 v(xreg.xout_s2.m)=0 v(xreg.xout_s2.m_in)=0 v(xreg.xout_s2.s_in)=0 v(s2)=0
.ic v(xreg.xout_s3.clk_bar)=1.8 v(xreg.xout_s3.m_bar)=1.8 v(xreg.xout_s3.q_bar)=1.8 v(xreg.xout_s3.m)=0 v(xreg.xout_s3.m_in)=0 v(xreg.xout_s3.s_in)=0 v(s3)=0
.ic v(xreg.xout_cout.clk_bar)=1.8 v(xreg.xout_cout.m_bar)=1.8 v(xreg.xout_cout.q_bar)=1.8 v(xreg.xout_cout.m)=0 v(xreg.xout_cout.m_in)=0 v(xreg.xout_cout.s_in)=0 v(cout)=0
.tran 5p 68150p 0 5p uic
.end
