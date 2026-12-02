* Abhinav Ray 2025102004 Part 1.6 registered CLA, period 1340 ps
.include TSMC_180nm.txt
.include registered_cla4.inc
VSUP vdd 0 1.8
VCLK clk 0 PULSE(0 1.8 1950p 100p 100p 570p 1340p)
XREG a0 a1 a2 a3 b0 b1 b2 b3 cin clk s0 s1 s2 s3 cout vdd 0 REGISTERED_CLA4
V_a0 a0 0 PWL(0 0
+ 2620p 0 2720p 1.8 9320p 1.8 9420p 0 10660p 0 10760p 1.8 12000p 1.8 12100p 0
+ 13340p 0 13440p 1.8 16020p 1.8 16120p 0 17360p 0 17460p 1.8 20040p 1.8 20140p 0
+ 21380p 0 21480p 1.8 24060p 1.8 24160p 0 25400p 0 25500p 1.8 29420p 1.8 29520p 0
+ 30760p 0 30860p 1.8 33440p 1.8 33540p 0 34780p 0 34880p 1.8 37460p 1.8 37560p 0
+ 38800p 0 38900p 1.8 44160p 1.8 44260p 0 48180p 0 48280p 1.8 49520p 1.8 49620p 0
+ 50860p 0 50960p 1.8 52200p 1.8 52300p 0 53540p 0 53640p 1.8 54880p 1.8 54980p 0
+ 56220p 0 56320p 1.8 58900p 1.8 59000p 0
+ )
V_a1 a1 0 PWL(0 0
+ 2620p 0 2720p 1.8 9320p 1.8 9420p 0 13340p 0 13440p 1.8 16020p 1.8 16120p 0
+ 17360p 0 17460p 1.8 20040p 1.8 20140p 0 21380p 0 21480p 1.8 22720p 1.8 22820p 0
+ 24060p 0 24160p 1.8 25400p 1.8 25500p 0 26740p 0 26840p 1.8 29420p 1.8 29520p 0
+ 30760p 0 30860p 1.8 33440p 1.8 33540p 0 36120p 0 36220p 1.8 45500p 1.8 45600p 0
+ 46840p 0 46940p 1.8 48180p 1.8 48280p 0 52200p 0 52300p 1.8 57560p 1.8 57660p 0
+ 61580p 0 61680p 1.8 64260p 1.8 64360p 0
+ )
V_a2 a2 0 PWL(0 0
+ 2620p 0 2720p 1.8 9320p 1.8 9420p 0 13340p 0 13440p 1.8 16020p 1.8 16120p 0
+ 17360p 0 17460p 1.8 18700p 1.8 18800p 0 21380p 0 21480p 1.8 22720p 1.8 22820p 0
+ 24060p 0 24160p 1.8 29420p 1.8 29520p 0 33440p 0 33540p 1.8 34780p 1.8 34880p 0
+ 37460p 0 37560p 1.8 45500p 1.8 45600p 0 46840p 0 46940p 1.8 52200p 1.8 52300p 0
+ 53540p 0 53640p 1.8 56220p 1.8 56320p 0 61580p 0 61680p 1.8 64260p 1.8 64360p 0
+ )
V_a3 a3 0 PWL(0 0
+ 2620p 0 2720p 1.8 9320p 1.8 9420p 0 16020p 0 16120p 1.8 18700p 1.8 18800p 0
+ 21380p 0 21480p 1.8 22720p 1.8 22820p 0 25400p 0 25500p 1.8 26740p 1.8 26840p 0
+ 28080p 0 28180p 1.8 33440p 1.8 33540p 0 37460p 0 37560p 1.8 40140p 1.8 40240p 0
+ 41480p 0 41580p 1.8 42820p 1.8 42920p 0 45500p 0 45600p 1.8 50860p 1.8 50960p 0
+ 53540p 0 53640p 1.8 54880p 1.8 54980p 0 57560p 0 57660p 1.8 58900p 1.8 59000p 0
+ 60240p 0 60340p 1.8 62920p 1.8 63020p 0
+ )
V_b0 b0 0 PWL(0 0
+ 6640p 0 6740p 1.8 7980p 1.8 8080p 0 9320p 0 9420p 1.8 13340p 1.8 13440p 0
+ 17360p 0 17460p 1.8 20040p 1.8 20140p 0 24060p 0 24160p 1.8 25400p 1.8 25500p 0
+ 29420p 0 29520p 1.8 30760p 1.8 30860p 0 33440p 0 33540p 1.8 34780p 1.8 34880p 0
+ 36120p 0 36220p 1.8 38800p 1.8 38900p 0 48180p 0 48280p 1.8 49520p 1.8 49620p 0
+ 50860p 0 50960p 1.8 57560p 1.8 57660p 0 60240p 0 60340p 1.8 61580p 1.8 61680p 0
+ 62920p 0 63020p 1.8 64260p 1.8 64360p 0
+ )
V_b1 b1 0 PWL(0 0
+ 9320p 0 9420p 1.8 13340p 1.8 13440p 0 17360p 0 17460p 1.8 18700p 1.8 18800p 0
+ 24060p 0 24160p 1.8 28080p 1.8 28180p 0 29420p 0 29520p 1.8 33440p 1.8 33540p 0
+ 34780p 0 34880p 1.8 36120p 1.8 36220p 0 38800p 0 38900p 1.8 40140p 1.8 40240p 0
+ 41480p 0 41580p 1.8 44160p 1.8 44260p 0 48180p 0 48280p 1.8 49520p 1.8 49620p 0
+ 52200p 0 52300p 1.8 61580p 1.8 61680p 0 62920p 0 63020p 1.8 64260p 1.8 64360p 0
+ )
V_b2 b2 0 PWL(0 0
+ 9320p 0 9420p 1.8 13340p 1.8 13440p 0 17360p 0 17460p 1.8 20040p 1.8 20140p 0
+ 24060p 0 24160p 1.8 29420p 1.8 29520p 0 33440p 0 33540p 1.8 34780p 1.8 34880p 0
+ 36120p 0 36220p 1.8 37460p 1.8 37560p 0 38800p 0 38900p 1.8 50860p 1.8 50960p 0
+ 53540p 0 53640p 1.8 54880p 1.8 54980p 0 57560p 0 57660p 1.8 58900p 1.8 59000p 0
+ )
V_b3 b3 0 PWL(0 0
+ 9320p 0 9420p 1.8 18700p 1.8 18800p 0 22720p 0 22820p 1.8 28080p 1.8 28180p 0
+ 29420p 0 29520p 1.8 30760p 1.8 30860p 0 32100p 0 32200p 1.8 34780p 1.8 34880p 0
+ 37460p 0 37560p 1.8 40140p 1.8 40240p 0 46840p 0 46940p 1.8 48180p 1.8 48280p 0
+ 49520p 0 49620p 1.8 50860p 1.8 50960p 0 56220p 0 56320p 1.8 57560p 1.8 57660p 0
+ )
V_cin cin 0 PWL(0 0
+ 3960p 0 4060p 1.8 5300p 1.8 5400p 0 14680p 0 14780p 1.8 16020p 1.8 16120p 0
+ 17360p 0 17460p 1.8 18700p 1.8 18800p 0 21380p 0 21480p 1.8 22720p 1.8 22820p 0
+ 24060p 0 24160p 1.8 28080p 1.8 28180p 0 29420p 0 29520p 1.8 32100p 1.8 32200p 0
+ 34780p 0 34880p 1.8 40140p 1.8 40240p 0 42820p 0 42920p 1.8 46840p 1.8 46940p 0
+ 48180p 0 48280p 1.8 49520p 1.8 49620p 0 50860p 0 50960p 1.8 53540p 1.8 53640p 0
+ 54880p 0 54980p 1.8 56220p 1.8 56320p 0 58900p 0 59000p 1.8 64260p 1.8 64360p 0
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
.tran 5p 67660p 0 5p uic
.end
