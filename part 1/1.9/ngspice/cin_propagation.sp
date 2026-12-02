* Abhinav Ray 2025102004 - 1.9 extracted CLA - Cin propagation
.include TSMC_180nm.txt
.include registered_cla4_extracted.inc
VSUP vdd 0 1.8
VCLK clk 0 PULSE(0 1.8 1950p 100p 100p 2400p 5000p)
XREG a0 a1 a2 a3 b0 b1 b2 b3 cin clk s0 s1 s2 s3 cout vdd 0 REGISTERED_CLA4
V_a0 a0 0 1.8
V_a1 a1 0 1.8
V_a2 a2 0 1.8
V_a3 a3 0 1.8
V_b0 b0 0 0
V_b1 b1 0 0
V_b2 b2 0 0
V_b3 b3 0 0
V_cin cin 0 PWL(0 0 9.45n 0 9.55n 1.8 24.45n 1.8 24.55n 0)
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
.tran 15p 40n 0 15p uic
.measure tran tp_sum0_fall TRIG v(xreg.rcin) VAL=0.9 TD=11n rise=1 TARG v(xreg.sum0) VAL=0.9 TD=11n fall=1
.measure tran tp_sum1_fall TRIG v(xreg.rcin) VAL=0.9 TD=11n rise=1 TARG v(xreg.sum1) VAL=0.9 TD=11n fall=1
.measure tran tp_sum2_fall TRIG v(xreg.rcin) VAL=0.9 TD=11n rise=1 TARG v(xreg.sum2) VAL=0.9 TD=11n fall=1
.measure tran tp_sum3_fall TRIG v(xreg.rcin) VAL=0.9 TD=11n rise=1 TARG v(xreg.sum3) VAL=0.9 TD=11n fall=1
.measure tran tp_c4_rise TRIG v(xreg.rcin) VAL=0.9 TD=11n rise=1 TARG v(xreg.c4) VAL=0.9 TD=11n rise=1
.measure tran tp_sum0_rise TRIG v(xreg.rcin) VAL=0.9 TD=26n fall=1 TARG v(xreg.sum0) VAL=0.9 TD=26n rise=1
.measure tran tp_sum1_rise TRIG v(xreg.rcin) VAL=0.9 TD=26n fall=1 TARG v(xreg.sum1) VAL=0.9 TD=26n rise=1
.measure tran tp_sum2_rise TRIG v(xreg.rcin) VAL=0.9 TD=26n fall=1 TARG v(xreg.sum2) VAL=0.9 TD=26n rise=1
.measure tran tp_sum3_rise TRIG v(xreg.rcin) VAL=0.9 TD=26n fall=1 TARG v(xreg.sum3) VAL=0.9 TD=26n rise=1
.measure tran tp_c4_fall TRIG v(xreg.rcin) VAL=0.9 TD=26n fall=1 TARG v(xreg.c4) VAL=0.9 TD=26n fall=1
.end
