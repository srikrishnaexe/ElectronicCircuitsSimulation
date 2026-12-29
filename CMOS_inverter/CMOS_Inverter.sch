v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 80 -40 80 60 {lab=vout}
N -10 -70 40 -70 {lab=vin}
N -10 -70 -10 80 {lab=vin}
N -10 80 40 80 {lab=vin}
N 80 -160 80 -100 {lab=vcc}
N 80 -130 120 -130 {lab=vcc}
N 120 -130 120 -70 {lab=vcc}
N 80 -70 120 -70 {lab=vcc}
N 80 110 80 150 {lab=0}
N 80 80 130 80 {lab=vout}
N 130 20 130 80 {lab=vout}
N 80 20 130 20 {lab=vout}
N -30 0 -10 -0 {lab=vin}
N 80 -0 100 0 {lab=vout}
N 80 -170 80 -160 {lab=vcc}
C {vsource.sym} -140 -30 0 0 {name=vin value=1.8v savecurrent=false}
C {sky130_fd_pr/nfet_01v8.sym} 60 80 0 0 {name=M3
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
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet_01v8.sym} 60 -70 0 0 {name=M1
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
model=pfet_01v8
spiceprefix=X
}
C {gnd.sym} -140 0 0 0 {name=l1 lab=0}
C {gnd.sym} -150 110 0 0 {name=l2 lab=0}
C {vsource.sym} -150 80 0 0 {name=vcc value="pulse(0 1.8 1ns 1ns 1ns 5ns 10ns)" savecurrent=false}
C {lab_pin.sym} -140 -60 0 0 {name=p1 sig_type=std_logic lab=vcc
}
C {lab_pin.sym} -150 50 0 0 {name=p2 sig_type=std_logic lab=vin}
C {lab_pin.sym} -30 0 0 0 {name=p3 sig_type=std_logic lab=vin}
C {lab_pin.sym} 80 -170 0 0 {name=p4 sig_type=std_logic lab=vcc

}
C {lab_pin.sym} 100 0 2 0 {name=p6 sig_type=std_logic lab=vout}
C {gnd.sym} 80 150 0 0 {name=l3 lab=0}
C {code_shown.sym} 240 -110 0 0 {name=s1 only_toplevel=false value=
"
.lib /home/srikrishna/Downloads/open_pdks/sky130/sky130A/libs.tech/ngspice/sky130.lib.spice tt tt
.tran 10p 10n
.control
  run
  plot v(vout) v(vin)
.endc
" }
