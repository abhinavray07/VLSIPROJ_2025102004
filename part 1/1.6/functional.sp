* Abhinav Ray 2025102004 Part 1.6 registered CLA, period 2000 ps
.include TSMC_180nm.txt
.include registered_cla4.inc
VSUP vdd 0 1.8
VCLK clk 0 PULSE(0 1.8 1950p 100p 100p 900p 2000p)
XREG a0 a1 a2 a3 b0 b1 b2 b3 cin clk s0 s1 s2 s3 cout vdd 0 REGISTERED_CLA4
V_a0 a0 0 PWL(0 0
+ 2950p 0 3050p 1.8 12950p 1.8 13050p 0 14950p 0 15050p 1.8 16950p 1.8 17050p 0
+ 18950p 0 19050p 1.8 22950p 1.8 23050p 0 24950p 0 25050p 1.8 28950p 1.8 29050p 0
+ 30950p 0 31050p 1.8 34950p 1.8 35050p 0 36950p 0 37050p 1.8 42950p 1.8 43050p 0
+ 44950p 0 45050p 1.8 48950p 1.8 49050p 0 50950p 0 51050p 1.8 54950p 1.8 55050p 0
+ 56950p 0 57050p 1.8 64950p 1.8 65050p 0 70950p 0 71050p 1.8 72950p 1.8 73050p 0
+ 74950p 0 75050p 1.8 76950p 1.8 77050p 0 78950p 0 79050p 1.8 80950p 1.8 81050p 0
+ 82950p 0 83050p 1.8 86950p 1.8 87050p 0
+ )
V_a1 a1 0 PWL(0 0
+ 2950p 0 3050p 1.8 12950p 1.8 13050p 0 18950p 0 19050p 1.8 22950p 1.8 23050p 0
+ 24950p 0 25050p 1.8 28950p 1.8 29050p 0 30950p 0 31050p 1.8 32950p 1.8 33050p 0
+ 34950p 0 35050p 1.8 36950p 1.8 37050p 0 38950p 0 39050p 1.8 42950p 1.8 43050p 0
+ 44950p 0 45050p 1.8 48950p 1.8 49050p 0 52950p 0 53050p 1.8 66950p 1.8 67050p 0
+ 68950p 0 69050p 1.8 70950p 1.8 71050p 0 76950p 0 77050p 1.8 84950p 1.8 85050p 0
+ 90950p 0 91050p 1.8 94950p 1.8 95050p 0
+ )
V_a2 a2 0 PWL(0 0
+ 2950p 0 3050p 1.8 12950p 1.8 13050p 0 18950p 0 19050p 1.8 22950p 1.8 23050p 0
+ 24950p 0 25050p 1.8 26950p 1.8 27050p 0 30950p 0 31050p 1.8 32950p 1.8 33050p 0
+ 34950p 0 35050p 1.8 42950p 1.8 43050p 0 48950p 0 49050p 1.8 50950p 1.8 51050p 0
+ 54950p 0 55050p 1.8 66950p 1.8 67050p 0 68950p 0 69050p 1.8 76950p 1.8 77050p 0
+ 78950p 0 79050p 1.8 82950p 1.8 83050p 0 90950p 0 91050p 1.8 94950p 1.8 95050p 0
+ )
V_a3 a3 0 PWL(0 0
+ 2950p 0 3050p 1.8 12950p 1.8 13050p 0 22950p 0 23050p 1.8 26950p 1.8 27050p 0
+ 30950p 0 31050p 1.8 32950p 1.8 33050p 0 36950p 0 37050p 1.8 38950p 1.8 39050p 0
+ 40950p 0 41050p 1.8 48950p 1.8 49050p 0 54950p 0 55050p 1.8 58950p 1.8 59050p 0
+ 60950p 0 61050p 1.8 62950p 1.8 63050p 0 66950p 0 67050p 1.8 74950p 1.8 75050p 0
+ 78950p 0 79050p 1.8 80950p 1.8 81050p 0 84950p 0 85050p 1.8 86950p 1.8 87050p 0
+ 88950p 0 89050p 1.8 92950p 1.8 93050p 0
+ )
V_b0 b0 0 PWL(0 0
+ 8950p 0 9050p 1.8 10950p 1.8 11050p 0 12950p 0 13050p 1.8 18950p 1.8 19050p 0
+ 24950p 0 25050p 1.8 28950p 1.8 29050p 0 34950p 0 35050p 1.8 36950p 1.8 37050p 0
+ 42950p 0 43050p 1.8 44950p 1.8 45050p 0 48950p 0 49050p 1.8 50950p 1.8 51050p 0
+ 52950p 0 53050p 1.8 56950p 1.8 57050p 0 70950p 0 71050p 1.8 72950p 1.8 73050p 0
+ 74950p 0 75050p 1.8 84950p 1.8 85050p 0 88950p 0 89050p 1.8 90950p 1.8 91050p 0
+ 92950p 0 93050p 1.8 94950p 1.8 95050p 0
+ )
V_b1 b1 0 PWL(0 0
+ 12950p 0 13050p 1.8 18950p 1.8 19050p 0 24950p 0 25050p 1.8 26950p 1.8 27050p 0
+ 34950p 0 35050p 1.8 40950p 1.8 41050p 0 42950p 0 43050p 1.8 48950p 1.8 49050p 0
+ 50950p 0 51050p 1.8 52950p 1.8 53050p 0 56950p 0 57050p 1.8 58950p 1.8 59050p 0
+ 60950p 0 61050p 1.8 64950p 1.8 65050p 0 70950p 0 71050p 1.8 72950p 1.8 73050p 0
+ 76950p 0 77050p 1.8 90950p 1.8 91050p 0 92950p 0 93050p 1.8 94950p 1.8 95050p 0
+ )
V_b2 b2 0 PWL(0 0
+ 12950p 0 13050p 1.8 18950p 1.8 19050p 0 24950p 0 25050p 1.8 28950p 1.8 29050p 0
+ 34950p 0 35050p 1.8 42950p 1.8 43050p 0 48950p 0 49050p 1.8 50950p 1.8 51050p 0
+ 52950p 0 53050p 1.8 54950p 1.8 55050p 0 56950p 0 57050p 1.8 74950p 1.8 75050p 0
+ 78950p 0 79050p 1.8 80950p 1.8 81050p 0 84950p 0 85050p 1.8 86950p 1.8 87050p 0
+ )
V_b3 b3 0 PWL(0 0
+ 12950p 0 13050p 1.8 26950p 1.8 27050p 0 32950p 0 33050p 1.8 40950p 1.8 41050p 0
+ 42950p 0 43050p 1.8 44950p 1.8 45050p 0 46950p 0 47050p 1.8 50950p 1.8 51050p 0
+ 54950p 0 55050p 1.8 58950p 1.8 59050p 0 68950p 0 69050p 1.8 70950p 1.8 71050p 0
+ 72950p 0 73050p 1.8 74950p 1.8 75050p 0 82950p 0 83050p 1.8 84950p 1.8 85050p 0
+ )
V_cin cin 0 PWL(0 0
+ 4950p 0 5050p 1.8 6950p 1.8 7050p 0 20950p 0 21050p 1.8 22950p 1.8 23050p 0
+ 24950p 0 25050p 1.8 26950p 1.8 27050p 0 30950p 0 31050p 1.8 32950p 1.8 33050p 0
+ 34950p 0 35050p 1.8 40950p 1.8 41050p 0 42950p 0 43050p 1.8 46950p 1.8 47050p 0
+ 50950p 0 51050p 1.8 58950p 1.8 59050p 0 62950p 0 63050p 1.8 68950p 1.8 69050p 0
+ 70950p 0 71050p 1.8 72950p 1.8 73050p 0 74950p 0 75050p 1.8 78950p 1.8 79050p 0
+ 80950p 0 81050p 1.8 82950p 1.8 83050p 0 86950p 0 87050p 1.8 94950p 1.8 95050p 0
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
.tran 5p 100000p 0 5p uic
.end
