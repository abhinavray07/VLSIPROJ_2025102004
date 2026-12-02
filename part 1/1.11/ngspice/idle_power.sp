* Abhinav Ray 2025102004 - Part 1.11 - idle_power
.include TSMC_180nm.txt
.include registered_cla4_extracted.inc
VSUP vdd 0 1.8
VCLK clk 0 PWL(0 0 1950p 0 2050p 1.8 3650p 1.8 3750p 0 5450p 0 5550p 1.8 7150p 1.8 7250p 0)
XREG a0 a1 a2 a3 b0 b1 b2 b3 cin clk s0 s1 s2 s3 cout vdd 0 REGISTERED_CLA4
V_a0 a0 0 0
V_a1 a1 0 0
V_a2 a2 0 0
V_a3 a3 0 0
V_b0 b0 0 0
V_b1 b1 0 0
V_b2 b2 0 0
V_b3 b3 0 0
V_cin cin 0 0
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
.tran 15p 61n 0 15p uic
* Proxy node: its numeric voltage is the instantaneous VDD power in watts.
B_power p_draw 0 V = {-V(vdd)*I(VSUP)}
.measure tran pavg AVG v(p_draw) FROM=30000p TO=60000p
.measure tran energy INTEG v(p_draw) FROM=30000p TO=60000p
.end
