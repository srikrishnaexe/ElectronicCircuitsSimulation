v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
C {CMOS_Inverter.sym} -30 120 0 0 {name=x1}
C {vsource.sym} -260 -100 0 0 {name=vin value="PULSE(0 1.8 1n 100p 100p 5n 10n)" savecurrent=false savecurrent=false}
C {vsource.sym} -250 120 0 0 {name=Vdd value=1.8 savecurrent=false savecurrent=false}
C {lab_pin.sym} -50 0 0 0 {name=p1 sig_type=std_logic lab=vin}
C {lab_pin.sym} 40 -60 0 0 {name=p2 sig_type=std_logic lab=vdd}
C {gnd.sym} 40 60 0 0 {name=l1 lab=GND}
C {code_shown.sym} 150 -160 0 0 {name=VTC only_toplevel=false value=
"
.lib /home/srikrishna/Downloads/open_pdks/sky130/sky130A/libs.tech/ngspice/sky130.lib.spice tt
.control
  save all
  tran 10p 30n
  plot v(vin) v(vout)
.endc
" }
C {lab_pin.sym} 160 0 2 0 {name=p3 sig_type=std_logic lab=vout}
C {lab_pin.sym} -260 -130 0 0 {name=p4 sig_type=std_logic lab=vin}
C {gnd.sym} -260 -70 0 0 {name=l2 lab=GND}
C {lab_pin.sym} -250 90 0 0 {name=p5 sig_type=std_logic lab=vdd}
C {gnd.sym} -250 150 0 0 {name=l3 lab=GND}
