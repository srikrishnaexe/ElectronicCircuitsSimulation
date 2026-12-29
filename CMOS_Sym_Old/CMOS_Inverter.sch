v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 60 50 60 130 {lab=vout}
N 60 -140 60 -10 {lab=vdd}
N 60 -70 130 -70 {lab=vdd}
N 130 -70 130 20 {lab=vdd}
N 60 20 130 20 {lab=vdd}
N -40 20 20 20 {lab=vin}
N -40 20 -40 160 {lab=vin}
N -40 160 20 160 {lab=vin}
N -190 90 -40 90 {lab=vin}
N 60 90 240 90 {lab=vout}
N 60 190 60 250 {lab=gnd}
N 60 160 140 160 {lab=gnd}
N 140 160 140 220 {lab=gnd}
N 60 220 140 220 {lab=gnd}
C {/home/srikrishna/Downloads/open_pdks/sky130/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8_lvt.sym} 40 160 0 0 {name=M3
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
C {/home/srikrishna/Downloads/open_pdks/sky130/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8_lvt.sym} 40 20 0 0 {name=M1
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
C {ipin.sym} -190 90 0 0 {name=p6 lab=vin}
C {ipin.sym} 60 250 0 0 {name=p2 lab=gnd
}
C {ipin.sym} 60 -140 0 0 {name=p1 lab=vdd
}
C {opin.sym} 240 90 0 0 {name=p3 lab=vout}
