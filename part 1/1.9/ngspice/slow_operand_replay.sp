* Abhinav Ray 2025102004 - 1.9 extracted CLA - replay of slow vector
.include TSMC_180nm.txt
.include registered_cla4_extracted.inc
VSUP vdd 0 1.8
VCLK clk 0 PULSE(0 1.8 1950p 100p 100p 2400p 5000p)
XREG a0 a1 a2 a3 b0 b1 b2 b3 cin clk s0 s1 s2 s3 cout vdd 0 REGISTERED_CLA4
V_a0 a0 0 PWL(0 0
+ 4450p 0 4550p 1.8 29450p 1.8 29550p 0 34450p 0 34550p 1.8 39450p 1.8 39550p 0
+ 44450p 0 44550p 1.8 54450p 1.8 54550p 0 59450p 0 59550p 1.8 69450p 1.8 69550p 0
+ 74450p 0 74550p 1.8 84450p 1.8 84550p 0 89450p 0 89550p 1.8 104450p 1.8 104550p 0
+ 109450p 0 109550p 1.8 119450p 1.8 119550p 0 124450p 0 124550p 1.8 134450p 1.8 134550p 0
+ 139450p 0 139550p 1.8 159450p 1.8 159550p 0 174450p 0 174550p 1.8 179450p 1.8 179550p 0
+ 184450p 0 184550p 1.8 189450p 1.8 189550p 0 194450p 0 194550p 1.8 199450p 1.8 199550p 0
+ 204450p 0 204550p 1.8 214450p 1.8 214550p 0
+ )
V_a1 a1 0 PWL(0 0
+ 4450p 0 4550p 1.8 29450p 1.8 29550p 0 44450p 0 44550p 1.8 54450p 1.8 54550p 0
+ 59450p 0 59550p 1.8 69450p 1.8 69550p 0 74450p 0 74550p 1.8 79450p 1.8 79550p 0
+ 84450p 0 84550p 1.8 89450p 1.8 89550p 0 94450p 0 94550p 1.8 104450p 1.8 104550p 0
+ 109450p 0 109550p 1.8 119450p 1.8 119550p 0 129450p 0 129550p 1.8 164450p 1.8 164550p 0
+ 169450p 0 169550p 1.8 174450p 1.8 174550p 0 189450p 0 189550p 1.8 209450p 1.8 209550p 0
+ 224450p 0 224550p 1.8 234450p 1.8 234550p 0
+ )
V_a2 a2 0 PWL(0 0
+ 4450p 0 4550p 1.8 29450p 1.8 29550p 0 44450p 0 44550p 1.8 54450p 1.8 54550p 0
+ 59450p 0 59550p 1.8 64450p 1.8 64550p 0 74450p 0 74550p 1.8 79450p 1.8 79550p 0
+ 84450p 0 84550p 1.8 104450p 1.8 104550p 0 119450p 0 119550p 1.8 124450p 1.8 124550p 0
+ 134450p 0 134550p 1.8 164450p 1.8 164550p 0 169450p 0 169550p 1.8 189450p 1.8 189550p 0
+ 194450p 0 194550p 1.8 204450p 1.8 204550p 0 224450p 0 224550p 1.8 234450p 1.8 234550p 0
+ )
V_a3 a3 0 PWL(0 0
+ 4450p 0 4550p 1.8 29450p 1.8 29550p 0 54450p 0 54550p 1.8 64450p 1.8 64550p 0
+ 74450p 0 74550p 1.8 79450p 1.8 79550p 0 89450p 0 89550p 1.8 94450p 1.8 94550p 0
+ 99450p 0 99550p 1.8 119450p 1.8 119550p 0 134450p 0 134550p 1.8 144450p 1.8 144550p 0
+ 149450p 0 149550p 1.8 154450p 1.8 154550p 0 164450p 0 164550p 1.8 184450p 1.8 184550p 0
+ 194450p 0 194550p 1.8 199450p 1.8 199550p 0 209450p 0 209550p 1.8 214450p 1.8 214550p 0
+ 219450p 0 219550p 1.8 229450p 1.8 229550p 0
+ )
V_b0 b0 0 PWL(0 0
+ 19450p 0 19550p 1.8 24450p 1.8 24550p 0 29450p 0 29550p 1.8 44450p 1.8 44550p 0
+ 59450p 0 59550p 1.8 69450p 1.8 69550p 0 84450p 0 84550p 1.8 89450p 1.8 89550p 0
+ 104450p 0 104550p 1.8 109450p 1.8 109550p 0 119450p 0 119550p 1.8 124450p 1.8 124550p 0
+ 129450p 0 129550p 1.8 139450p 1.8 139550p 0 174450p 0 174550p 1.8 179450p 1.8 179550p 0
+ 184450p 0 184550p 1.8 209450p 1.8 209550p 0 219450p 0 219550p 1.8 224450p 1.8 224550p 0
+ 229450p 0 229550p 1.8 234450p 1.8 234550p 0
+ )
V_b1 b1 0 PWL(0 0
+ 29450p 0 29550p 1.8 44450p 1.8 44550p 0 59450p 0 59550p 1.8 64450p 1.8 64550p 0
+ 84450p 0 84550p 1.8 99450p 1.8 99550p 0 104450p 0 104550p 1.8 119450p 1.8 119550p 0
+ 124450p 0 124550p 1.8 129450p 1.8 129550p 0 139450p 0 139550p 1.8 144450p 1.8 144550p 0
+ 149450p 0 149550p 1.8 159450p 1.8 159550p 0 174450p 0 174550p 1.8 179450p 1.8 179550p 0
+ 189450p 0 189550p 1.8 224450p 1.8 224550p 0 229450p 0 229550p 1.8 234450p 1.8 234550p 0
+ )
V_b2 b2 0 PWL(0 0
+ 29450p 0 29550p 1.8 44450p 1.8 44550p 0 59450p 0 59550p 1.8 69450p 1.8 69550p 0
+ 84450p 0 84550p 1.8 104450p 1.8 104550p 0 119450p 0 119550p 1.8 124450p 1.8 124550p 0
+ 129450p 0 129550p 1.8 134450p 1.8 134550p 0 139450p 0 139550p 1.8 184450p 1.8 184550p 0
+ 194450p 0 194550p 1.8 199450p 1.8 199550p 0 209450p 0 209550p 1.8 214450p 1.8 214550p 0
+ )
V_b3 b3 0 PWL(0 0
+ 29450p 0 29550p 1.8 64450p 1.8 64550p 0 79450p 0 79550p 1.8 99450p 1.8 99550p 0
+ 104450p 0 104550p 1.8 109450p 1.8 109550p 0 114450p 0 114550p 1.8 124450p 1.8 124550p 0
+ 134450p 0 134550p 1.8 144450p 1.8 144550p 0 169450p 0 169550p 1.8 174450p 1.8 174550p 0
+ 179450p 0 179550p 1.8 184450p 1.8 184550p 0 204450p 0 204550p 1.8 209450p 1.8 209550p 0
+ )
V_cin cin 0 PWL(0 0
+ 9450p 0 9550p 1.8 14450p 1.8 14550p 0 49450p 0 49550p 1.8 54450p 1.8 54550p 0
+ 59450p 0 59550p 1.8 64450p 1.8 64550p 0 74450p 0 74550p 1.8 79450p 1.8 79550p 0
+ 84450p 0 84550p 1.8 99450p 1.8 99550p 0 104450p 0 104550p 1.8 114450p 1.8 114550p 0
+ 124450p 0 124550p 1.8 144450p 1.8 144550p 0 154450p 0 154550p 1.8 169450p 1.8 169550p 0
+ 174450p 0 174550p 1.8 179450p 1.8 179550p 0 184450p 0 184550p 1.8 194450p 1.8 194550p 0
+ 199450p 0 199550p 1.8 204450p 1.8 204550p 0 214450p 0 214550p 1.8 234450p 1.8 234550p 0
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
.tran 15p 247100p 0 15p uic
.measure tran tp_vector44_s2 TRIG v(xreg.ra3) VAL=0.9 TD=221.9n RISE=1 TARG v(xreg.sum2) VAL=0.9 TD=221.9n RISE=1
.end
