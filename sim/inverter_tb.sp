* Inverter testbench - HSPICE - SAED 32/28 nm
* Reconstructed from the project slides (slides 6 and 11).
* CHECK against your original deck before committing; adjust the .lib path to your PDK install.
*
* Pre-layout : keep the schematic .include below
* Post-layout: comment it out and include the StarRC output instead:
*   .include '../extracted/starrc_results.spf'
.include '../netlists/inverter.sp'
.lib '../pdk/saed32nm.lib' TT
.temp 25
.option post=2 measform=3
.param xvdd=1.05 xfreq=500Meg xper='1/xfreq' tr=100p tf=100p xpw='(xper/2)-tr'

vvdd vdd 0 xvdd
vvss vss 0 0
vin  in  0 pulse (0 xvdd 0 tr tf xpw xper)   $ 500 MHz, 100 ps edges
x1   in  out vdd vss INV
cload out 0 4f                              $ standard load
.tran 1p 10n

* ---------- measurements (2nd edge, after start-up) ----------
.meas tran trise trig v(out) val='0.1*xvdd' rise=2 targ v(out) val='0.9*xvdd' rise=2
.meas tran tfall trig v(out) val='0.9*xvdd' fall=2 targ v(out) val='0.1*xvdd' fall=2
.meas tran TriseTfallDiff param='abs(trise-tfall)/min(trise,tfall)*100'
.meas tran tpLH trig v(in) val='0.5*xvdd' rise=2 targ v(out) val='0.5*xvdd' fall=2
.meas tran tpHL trig v(in) val='0.5*xvdd' fall=2 targ v(out) val='0.5*xvdd' rise=2
.meas tran DelayDiff param='(abs(abs(tpLH)-abs(tpHL))/min(abs(tpLH),abs(tpHL)))*100'
.meas tran Avg_delay param='(abs(tpLH)+abs(tpHL))/2'
.meas tran outpw  trig v(out) val='0.5*xvdd' rise=2 targ v(out) val='0.5*xvdd' fall=2
.meas tran xper_out trig v(out) val='0.5*xvdd' rise=2 targ v(out) val='0.5*xvdd' rise=3
.meas tran DutyCycle param='outpw*100/xper_out'
.meas tran Iavg avg I(vvdd) from=1n to=10n
.meas tran Imax max I(vvdd) from=1n to=10n

* ---------- corners ----------
.alter FF case
.lib '../pdk/saed32nm.lib' FF
.temp -40
.param xvdd=1.155
.alter SS case
.lib '../pdk/saed32nm.lib' SS
.temp 125
.param xvdd=0.945
.alter FF hot case (worst-case leakage)
.lib '../pdk/saed32nm.lib' FF
.temp 125
.param xvdd=1.155
.end
