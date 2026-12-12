v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 170 -60 170 20 {lab=#net1}
N 170 -60 250 -60 {lab=#net1}
N 50 50 130 50 {lab=Vgs}
N 50 110 50 140 {lab=0}
N 250 -0 250 30 {lab=0}
N 170 100 170 110 {lab=0}
N 170 50 230 50 {lab=0}
N 230 50 230 100 {lab=0}
N 170 100 230 100 {lab=0}
N 170 80 170 100 {lab=0}
C {vsource.sym} 50 80 0 0 {name=Vgs value=0}
C {vsource.sym} 250 -30 0 0 {name=Vds value=0
}
C {/home/srikrishna/eda_tools/open_pdks/sky130/sky130B/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 150 50 0 0 {name=M1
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
C {gnd.sym} 50 140 0 0 {name=l1 lab=0}
C {gnd.sym} 250 30 0 0 {name=l2 lab=0}
C {gnd.sym} 170 110 0 0 {name=l3 lab=0}
C {code_shown.sym} 40 -170 0 0 {name=DC_simulation
only_toplevel=true

value=".lib /usr/local/share/pdk/sky130A/libs.tech/combined/sky130.lib.spice tt
.dc Vgs 0 1.8 1m Vds 0 1.8 0.5
.control	
run
plot -i(Vds)
.endc"
}
C {lab_pin.sym} 50 50 0 0 {name=p1 sig_type=std_logic lab=Vgs}
