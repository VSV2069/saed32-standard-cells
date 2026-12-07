* PMOS width sweep for the inverter - fixes the FF-corner mismatch (> 15%)
* Run: hspice sweep_pmos_width.sp -o sweep
* Read DelayDiff and TriseTfallDiff vs wp in sweep.mt0 (TT), .mt1 (FF), .mt2 (SS)
* Choose the wp that keeps all three corners below 15%.
.lib '../pdk/saed32nm.lib' TT
.temp 25
.param xvdd=1.05 xfreq=500Meg xper='1/xfreq' tr=100p tf=100p xpw='(xper/2)-tr'
.param wp=0.35u

vvdd vdd 0 xvdd
vvss vss 0 0
vin  in  0 pulse (0 xvdd 0 tr tf xpw xper)
xm0 out in vdd vdd p105 w=wp   l=0.03u nf=1 m=1
xm1 out in vss vss n105 w=0.2u l=0.03u nf=1 m=1
cload out 0 4f
.tran 1p 10n sweep wp 0.30u 0.46u 0.02u

.meas tran trise trig v(out) val='0.1*xvdd' rise=2 targ v(out) val='0.9*xvdd' rise=2
.meas tran tfall trig v(out) val='0.9*xvdd' fall=2 targ v(out) val='0.1*xvdd' fall=2
.meas tran TriseTfallDiff param='abs(trise-tfall)/min(trise,tfall)*100'
.meas tran tpLH trig v(in) val='0.5*xvdd' rise=2 targ v(out) val='0.5*xvdd' fall=2
.meas tran tpHL trig v(in) val='0.5*xvdd' fall=2 targ v(out) val='0.5*xvdd' rise=2
.meas tran DelayDiff param='(abs(abs(tpLH)-abs(tpHL))/min(abs(tpLH),abs(tpHL)))*100'

.alter FF case
.lib '../pdk/saed32nm.lib' FF
.temp -40
.param xvdd=1.155
.alter SS case
.lib '../pdk/saed32nm.lib' SS
.temp 125
.param xvdd=0.945
.end
