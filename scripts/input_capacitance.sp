* Input-capacitance check: integrate the current of the input SOURCE itself,
* so schematic and extracted runs measure the same physical quantity.
* Add these lines to inverter_tb.sp / buffer_tb.sp (works for both netlists):
.meas tran Qin  integ I(vin) from=2n to=3n
.meas tran Cin  param='abs(Qin)/xvdd'
