* Inverter (INVX1) - SAED 32/28 nm, schematic netlist
* Project S3, UFAR / Synopsys Armenia
* Ports: in out vdd vss
.subckt INV in out vdd vss
xm0 out in vdd vdd p105 w=0.35u l=0.03u nf=1 m=1
xm1 out in vss vss n105 w=0.2u  l=0.03u nf=1 m=1
.ends INV
