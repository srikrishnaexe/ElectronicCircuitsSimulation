v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 180 30 180 60 {lab=0}
N -160 50 -160 70 {lab=0}
N 110 -120 190 -120 {lab=#net1}
N 180 -120 180 -10 {lab=#net1}
N -160 -10 -120 -10 {lab=#net2}
C {buffer.sym} 30 10 0 0 {name=x1}
C {vsource.sym} 110 -90 0 0 {name=VP value=1.8 savecurrent=false}
C {vsource.sym} -160 20 0 0 {name=VA value="PULSE(0 1.8 1n 1n 1n 5n 10n)" savecurrent=false}
C {gnd.sym} 180 60 0 0 {name=l1 lab=0}
C {gnd.sym} -160 70 0 0 {name=l2 lab=0}
C {gnd.sym} 110 -60 0 0 {name=l3 lab=0}
C {code_shown.sym} -660 -150 0 0 {name=VTC only_toplevel=false value=
"
.lib /home/srikrishna/Downloads/open_pdks/sky130/sky130A/libs.tech/ngspice/sky130.lib.spice tt
.control
  save all
  tran 10p 40n
  plot v(A) v(Y)
  dc VA 0 1.8 0.01
  plot v(Y) vs v(A)
.endc
" }
C {lab_pin.sym} -160 -10 0 0 {name=p1 sig_type=std_logic lab=A}
C {lab_pin.sym} 180 10 0 1 {name=p2 sig_type=std_logic lab=Y}
