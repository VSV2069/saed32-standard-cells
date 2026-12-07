* Buffer - six tapered inverter stages - SAED 32/28 nm, schematic netlist
* Project S3, UFAR / Synopsys Armenia
* Ports: in out vdd vss
.subckt BUF in out vdd vss
xm0  net28 in    vdd vdd p105 w=0.35u  l=0.03u nf=1 m=1
xm1  net28 in    vss vss n105 w=0.2u   l=0.03u nf=1 m=1
xm2  net29 net28 vdd vdd p105 w=0.59u  l=0.03u nf=2 m=1
xm3  net29 net28 vss vss n105 w=0.34u  l=0.03u nf=2 m=1
xm8  net30 net29 vdd vdd p105 w=0.94u  l=0.03u nf=2 m=1
xm9  net30 net29 vss vss n105 w=0.54u  l=0.03u nf=2 m=1
xm12 net31 net30 vdd vdd p105 w=1.494u l=0.03u nf=3 m=1
xm13 net31 net30 vss vss n105 w=0.801u l=0.03u nf=3 m=1
xm16 net32 net31 vdd vdd p105 w=1.498u l=0.03u nf=3 m=1
xm17 net32 net31 vss vss n105 w=0.9u   l=0.03u nf=3 m=1
xm20 out   net32 vdd vdd p105 w=1.5u   l=0.03u nf=3 m=1
xm21 out   net32 vss vss n105 w=0.993u l=0.03u nf=3 m=1
.ends BUF
