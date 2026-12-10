v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 140 -50 140 30 {lab=vout}
N 50 -80 100 -80 {lab=vin}
N 50 -80 50 60 {lab=vin}
N 50 60 100 60 {lab=vin}
N -20 -10 50 -10 {lab=vin}
N 140 -10 210 -10 {lab=vout}
N 140 90 140 130 {lab=gnd}
N -70 -150 -70 -130 {lab=gnd}
N 140 130 140 160 {lab=gnd}
N -110 110 -110 130 {lab=gnd}
N 140 60 210 60 {lab=gnd}
N 210 60 210 120 {lab=gnd}
N 140 120 210 120 {lab=gnd}
N -70 -150 -70 -110 {lab=gnd}
N -110 110 -110 150 {lab=gnd}
N -70 -240 -70 -210 {lab=#net1}
N -70 -240 140 -240 {lab=#net1}
N 140 -240 140 -110 {lab=#net1}
N 140 -200 210 -200 {lab=#net1}
N 210 -200 210 -80 {lab=#net1}
N 140 -80 210 -80 {lab=#net1}
N -110 -10 -110 50 {lab=vin}
N -110 -10 -20 -10 {lab=vin}
C {vsource.sym} -70 -180 0 0 {name=Vdd value=1.8 savecurrent=false}
C {lab_pin.sym} -20 -10 0 0 {name=p2 sig_type=std_logic lab=vin}
C {lab_pin.sym} 140 130 0 0 {name=p3 sig_type=std_logic lab=gnd}
C {lab_pin.sym} 210 -10 2 0 {name=p4 sig_type=std_logic lab=vout}
C {vsource.sym} -110 80 0 0 {name=vin value="PULSE(0 1.8 1ns 1ns 1ns 5ns 10ns)" savecurrent=false}
C {lab_pin.sym} -110 50 0 0 {name=p5 sig_type=std_logic lab=vin}
C {gnd.sym} 140 160 0 0 {name=l1 lab=gnd
}
C {gnd.sym} -110 150 0 0 {name=l2 lab=gnd
}
C {gnd.sym} -70 -110 0 0 {name=l3 lab=gnd
}
C {/home/srikrishna/Downloads/open_pdks/sky130/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8_lvt.sym} 120 60 0 0 {name=M3
W=1
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8_lvt
spiceprefix=X
}
C {/home/srikrishna/Downloads/open_pdks/sky130/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8_lvt.sym} 120 -80 0 0 {name=M1
W=1
L=0.35
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8_lvt
spiceprefix=X
}
C {code_shown.sym} 400 -50 0 0 {name=s1 only_toplevel=false value=
"
.lib /home/srikrishna/Downloads/open_pdks/sky130/sky130A/libs.tech/ngspice/sky130.lib.spice tt tt
.tran 10p 10n
.control
  run
  plot v(vout) v(vin)
.endc
" }
