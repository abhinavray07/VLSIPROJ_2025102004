* Abhinav Ray 2025102004 Part 1.8 postlayout registered CLA, period 3400 ps
.include TSMC_180nm.txt
.include registered_cla4_extracted.inc
VSUP vdd 0 1.8
VCLK clk 0 PULSE(0 1.8 1950p 100p 100p 1600p 3400p)
XREG a0 a1 a2 a3 b0 b1 b2 b3 cin clk s0 s1 s2 s3 cout vdd 0 REGISTERED_CLA4
V_a0 a0 0 PWL(0 0
+ 3650p 0 3750p 1.8 20650p 1.8 20750p 0 24050p 0 24150p 1.8 27450p 1.8 27550p 0
+ 30850p 0 30950p 1.8 37650p 1.8 37750p 0 41050p 0 41150p 1.8 47850p 1.8 47950p 0
+ 51250p 0 51350p 1.8 58050p 1.8 58150p 0 61450p 0 61550p 1.8 71650p 1.8 71750p 0
+ 75050p 0 75150p 1.8 81850p 1.8 81950p 0 85250p 0 85350p 1.8 92050p 1.8 92150p 0
+ 95450p 0 95550p 1.8 109050p 1.8 109150p 0 119250p 0 119350p 1.8 122650p 1.8 122750p 0
+ 126050p 0 126150p 1.8 129450p 1.8 129550p 0 132850p 0 132950p 1.8 136250p 1.8 136350p 0
+ 139650p 0 139750p 1.8 146450p 1.8 146550p 0
+ )
V_a1 a1 0 PWL(0 0
+ 3650p 0 3750p 1.8 20650p 1.8 20750p 0 30850p 0 30950p 1.8 37650p 1.8 37750p 0
+ 41050p 0 41150p 1.8 47850p 1.8 47950p 0 51250p 0 51350p 1.8 54650p 1.8 54750p 0
+ 58050p 0 58150p 1.8 61450p 1.8 61550p 0 64850p 0 64950p 1.8 71650p 1.8 71750p 0
+ 75050p 0 75150p 1.8 81850p 1.8 81950p 0 88650p 0 88750p 1.8 112450p 1.8 112550p 0
+ 115850p 0 115950p 1.8 119250p 1.8 119350p 0 129450p 0 129550p 1.8 143050p 1.8 143150p 0
+ 153250p 0 153350p 1.8 160050p 1.8 160150p 0
+ )
V_a2 a2 0 PWL(0 0
+ 3650p 0 3750p 1.8 20650p 1.8 20750p 0 30850p 0 30950p 1.8 37650p 1.8 37750p 0
+ 41050p 0 41150p 1.8 44450p 1.8 44550p 0 51250p 0 51350p 1.8 54650p 1.8 54750p 0
+ 58050p 0 58150p 1.8 71650p 1.8 71750p 0 81850p 0 81950p 1.8 85250p 1.8 85350p 0
+ 92050p 0 92150p 1.8 112450p 1.8 112550p 0 115850p 0 115950p 1.8 129450p 1.8 129550p 0
+ 132850p 0 132950p 1.8 139650p 1.8 139750p 0 153250p 0 153350p 1.8 160050p 1.8 160150p 0
+ )
V_a3 a3 0 PWL(0 0
+ 3650p 0 3750p 1.8 20650p 1.8 20750p 0 37650p 0 37750p 1.8 44450p 1.8 44550p 0
+ 51250p 0 51350p 1.8 54650p 1.8 54750p 0 61450p 0 61550p 1.8 64850p 1.8 64950p 0
+ 68250p 0 68350p 1.8 81850p 1.8 81950p 0 92050p 0 92150p 1.8 98850p 1.8 98950p 0
+ 102250p 0 102350p 1.8 105650p 1.8 105750p 0 112450p 0 112550p 1.8 126050p 1.8 126150p 0
+ 132850p 0 132950p 1.8 136250p 1.8 136350p 0 143050p 0 143150p 1.8 146450p 1.8 146550p 0
+ 149850p 0 149950p 1.8 156650p 1.8 156750p 0
+ )
V_b0 b0 0 PWL(0 0
+ 13850p 0 13950p 1.8 17250p 1.8 17350p 0 20650p 0 20750p 1.8 30850p 1.8 30950p 0
+ 41050p 0 41150p 1.8 47850p 1.8 47950p 0 58050p 0 58150p 1.8 61450p 1.8 61550p 0
+ 71650p 0 71750p 1.8 75050p 1.8 75150p 0 81850p 0 81950p 1.8 85250p 1.8 85350p 0
+ 88650p 0 88750p 1.8 95450p 1.8 95550p 0 119250p 0 119350p 1.8 122650p 1.8 122750p 0
+ 126050p 0 126150p 1.8 143050p 1.8 143150p 0 149850p 0 149950p 1.8 153250p 1.8 153350p 0
+ 156650p 0 156750p 1.8 160050p 1.8 160150p 0
+ )
V_b1 b1 0 PWL(0 0
+ 20650p 0 20750p 1.8 30850p 1.8 30950p 0 41050p 0 41150p 1.8 44450p 1.8 44550p 0
+ 58050p 0 58150p 1.8 68250p 1.8 68350p 0 71650p 0 71750p 1.8 81850p 1.8 81950p 0
+ 85250p 0 85350p 1.8 88650p 1.8 88750p 0 95450p 0 95550p 1.8 98850p 1.8 98950p 0
+ 102250p 0 102350p 1.8 109050p 1.8 109150p 0 119250p 0 119350p 1.8 122650p 1.8 122750p 0
+ 129450p 0 129550p 1.8 153250p 1.8 153350p 0 156650p 0 156750p 1.8 160050p 1.8 160150p 0
+ )
V_b2 b2 0 PWL(0 0
+ 20650p 0 20750p 1.8 30850p 1.8 30950p 0 41050p 0 41150p 1.8 47850p 1.8 47950p 0
+ 58050p 0 58150p 1.8 71650p 1.8 71750p 0 81850p 0 81950p 1.8 85250p 1.8 85350p 0
+ 88650p 0 88750p 1.8 92050p 1.8 92150p 0 95450p 0 95550p 1.8 126050p 1.8 126150p 0
+ 132850p 0 132950p 1.8 136250p 1.8 136350p 0 143050p 0 143150p 1.8 146450p 1.8 146550p 0
+ )
V_b3 b3 0 PWL(0 0
+ 20650p 0 20750p 1.8 44450p 1.8 44550p 0 54650p 0 54750p 1.8 68250p 1.8 68350p 0
+ 71650p 0 71750p 1.8 75050p 1.8 75150p 0 78450p 0 78550p 1.8 85250p 1.8 85350p 0
+ 92050p 0 92150p 1.8 98850p 1.8 98950p 0 115850p 0 115950p 1.8 119250p 1.8 119350p 0
+ 122650p 0 122750p 1.8 126050p 1.8 126150p 0 139650p 0 139750p 1.8 143050p 1.8 143150p 0
+ )
V_cin cin 0 PWL(0 0
+ 7050p 0 7150p 1.8 10450p 1.8 10550p 0 34250p 0 34350p 1.8 37650p 1.8 37750p 0
+ 41050p 0 41150p 1.8 44450p 1.8 44550p 0 51250p 0 51350p 1.8 54650p 1.8 54750p 0
+ 58050p 0 58150p 1.8 68250p 1.8 68350p 0 71650p 0 71750p 1.8 78450p 1.8 78550p 0
+ 85250p 0 85350p 1.8 98850p 1.8 98950p 0 105650p 0 105750p 1.8 115850p 1.8 115950p 0
+ 119250p 0 119350p 1.8 122650p 1.8 122750p 0 126050p 0 126150p 1.8 132850p 1.8 132950p 0
+ 136250p 0 136350p 1.8 139650p 1.8 139750p 0 146450p 0 146550p 1.8 160050p 1.8 160150p 0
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
.tran 15p 168700p 0 15p uic
.end
