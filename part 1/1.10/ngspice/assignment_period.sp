* Abhinav Ray 2025102004 Part 1.8 postlayout registered CLA, period 2984 ps
.include TSMC_180nm.txt
.include registered_cla4_extracted.inc
VSUP vdd 0 1.8
VCLK clk 0 PULSE(0 1.8 1950p 100p 100p 1392p 2984p)
XREG a0 a1 a2 a3 b0 b1 b2 b3 cin clk s0 s1 s2 s3 cout vdd 0 REGISTERED_CLA4
V_a0 a0 0 PWL(0 0
+ 3442p 0 3542p 1.8 18362p 1.8 18462p 0 21346p 0 21446p 1.8 24330p 1.8 24430p 0
+ 27314p 0 27414p 1.8 33282p 1.8 33382p 0 36266p 0 36366p 1.8 42234p 1.8 42334p 0
+ 45218p 0 45318p 1.8 51186p 1.8 51286p 0 54170p 0 54270p 1.8 63122p 1.8 63222p 0
+ 66106p 0 66206p 1.8 72074p 1.8 72174p 0 75058p 0 75158p 1.8 81026p 1.8 81126p 0
+ 84010p 0 84110p 1.8 95946p 1.8 96046p 0 104898p 0 104998p 1.8 107882p 1.8 107982p 0
+ 110866p 0 110966p 1.8 113850p 1.8 113950p 0 116834p 0 116934p 1.8 119818p 1.8 119918p 0
+ 122802p 0 122902p 1.8 128770p 1.8 128870p 0
+ )
V_a1 a1 0 PWL(0 0
+ 3442p 0 3542p 1.8 18362p 1.8 18462p 0 27314p 0 27414p 1.8 33282p 1.8 33382p 0
+ 36266p 0 36366p 1.8 42234p 1.8 42334p 0 45218p 0 45318p 1.8 48202p 1.8 48302p 0
+ 51186p 0 51286p 1.8 54170p 1.8 54270p 0 57154p 0 57254p 1.8 63122p 1.8 63222p 0
+ 66106p 0 66206p 1.8 72074p 1.8 72174p 0 78042p 0 78142p 1.8 98930p 1.8 99030p 0
+ 101914p 0 102014p 1.8 104898p 1.8 104998p 0 113850p 0 113950p 1.8 125786p 1.8 125886p 0
+ 134738p 0 134838p 1.8 140706p 1.8 140806p 0
+ )
V_a2 a2 0 PWL(0 0
+ 3442p 0 3542p 1.8 18362p 1.8 18462p 0 27314p 0 27414p 1.8 33282p 1.8 33382p 0
+ 36266p 0 36366p 1.8 39250p 1.8 39350p 0 45218p 0 45318p 1.8 48202p 1.8 48302p 0
+ 51186p 0 51286p 1.8 63122p 1.8 63222p 0 72074p 0 72174p 1.8 75058p 1.8 75158p 0
+ 81026p 0 81126p 1.8 98930p 1.8 99030p 0 101914p 0 102014p 1.8 113850p 1.8 113950p 0
+ 116834p 0 116934p 1.8 122802p 1.8 122902p 0 134738p 0 134838p 1.8 140706p 1.8 140806p 0
+ )
V_a3 a3 0 PWL(0 0
+ 3442p 0 3542p 1.8 18362p 1.8 18462p 0 33282p 0 33382p 1.8 39250p 1.8 39350p 0
+ 45218p 0 45318p 1.8 48202p 1.8 48302p 0 54170p 0 54270p 1.8 57154p 1.8 57254p 0
+ 60138p 0 60238p 1.8 72074p 1.8 72174p 0 81026p 0 81126p 1.8 86994p 1.8 87094p 0
+ 89978p 0 90078p 1.8 92962p 1.8 93062p 0 98930p 0 99030p 1.8 110866p 1.8 110966p 0
+ 116834p 0 116934p 1.8 119818p 1.8 119918p 0 125786p 0 125886p 1.8 128770p 1.8 128870p 0
+ 131754p 0 131854p 1.8 137722p 1.8 137822p 0
+ )
V_b0 b0 0 PWL(0 0
+ 12394p 0 12494p 1.8 15378p 1.8 15478p 0 18362p 0 18462p 1.8 27314p 1.8 27414p 0
+ 36266p 0 36366p 1.8 42234p 1.8 42334p 0 51186p 0 51286p 1.8 54170p 1.8 54270p 0
+ 63122p 0 63222p 1.8 66106p 1.8 66206p 0 72074p 0 72174p 1.8 75058p 1.8 75158p 0
+ 78042p 0 78142p 1.8 84010p 1.8 84110p 0 104898p 0 104998p 1.8 107882p 1.8 107982p 0
+ 110866p 0 110966p 1.8 125786p 1.8 125886p 0 131754p 0 131854p 1.8 134738p 1.8 134838p 0
+ 137722p 0 137822p 1.8 140706p 1.8 140806p 0
+ )
V_b1 b1 0 PWL(0 0
+ 18362p 0 18462p 1.8 27314p 1.8 27414p 0 36266p 0 36366p 1.8 39250p 1.8 39350p 0
+ 51186p 0 51286p 1.8 60138p 1.8 60238p 0 63122p 0 63222p 1.8 72074p 1.8 72174p 0
+ 75058p 0 75158p 1.8 78042p 1.8 78142p 0 84010p 0 84110p 1.8 86994p 1.8 87094p 0
+ 89978p 0 90078p 1.8 95946p 1.8 96046p 0 104898p 0 104998p 1.8 107882p 1.8 107982p 0
+ 113850p 0 113950p 1.8 134738p 1.8 134838p 0 137722p 0 137822p 1.8 140706p 1.8 140806p 0
+ )
V_b2 b2 0 PWL(0 0
+ 18362p 0 18462p 1.8 27314p 1.8 27414p 0 36266p 0 36366p 1.8 42234p 1.8 42334p 0
+ 51186p 0 51286p 1.8 63122p 1.8 63222p 0 72074p 0 72174p 1.8 75058p 1.8 75158p 0
+ 78042p 0 78142p 1.8 81026p 1.8 81126p 0 84010p 0 84110p 1.8 110866p 1.8 110966p 0
+ 116834p 0 116934p 1.8 119818p 1.8 119918p 0 125786p 0 125886p 1.8 128770p 1.8 128870p 0
+ )
V_b3 b3 0 PWL(0 0
+ 18362p 0 18462p 1.8 39250p 1.8 39350p 0 48202p 0 48302p 1.8 60138p 1.8 60238p 0
+ 63122p 0 63222p 1.8 66106p 1.8 66206p 0 69090p 0 69190p 1.8 75058p 1.8 75158p 0
+ 81026p 0 81126p 1.8 86994p 1.8 87094p 0 101914p 0 102014p 1.8 104898p 1.8 104998p 0
+ 107882p 0 107982p 1.8 110866p 1.8 110966p 0 122802p 0 122902p 1.8 125786p 1.8 125886p 0
+ )
V_cin cin 0 PWL(0 0
+ 6426p 0 6526p 1.8 9410p 1.8 9510p 0 30298p 0 30398p 1.8 33282p 1.8 33382p 0
+ 36266p 0 36366p 1.8 39250p 1.8 39350p 0 45218p 0 45318p 1.8 48202p 1.8 48302p 0
+ 51186p 0 51286p 1.8 60138p 1.8 60238p 0 63122p 0 63222p 1.8 69090p 1.8 69190p 0
+ 75058p 0 75158p 1.8 86994p 1.8 87094p 0 92962p 0 93062p 1.8 101914p 1.8 102014p 0
+ 104898p 0 104998p 1.8 107882p 1.8 107982p 0 110866p 0 110966p 1.8 116834p 1.8 116934p 0
+ 119818p 0 119918p 1.8 122802p 1.8 122902p 0 128770p 0 128870p 1.8 140706p 1.8 140806p 0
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
.tran 15p 148316p 0 15p uic
.measure tran PAVG AVG par('-V(VDD)*I(VSUP)') FROM=2000p TO=145232p
.end
