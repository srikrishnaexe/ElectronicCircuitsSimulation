v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -140 -60 -140 -50 {lab=vin}
N -140 -60 -80 -60 {lab=vin}
N -20 -60 40 -60 {lab=vout}
N 40 -60 40 -50 {lab=vout}
N -140 10 40 10 {lab=0}
N -50 10 -50 20 {lab=0}
N 40 -60 70 -60 {lab=vout}
C {res.sym} -50 -60 3 0 {name=R1
value=1k
footprint=1206
device=resistor
m=1}
C {vsource.sym} -140 -20 0 0 {name=vin value="PULSE(0 1 0.5ns 100p 100p 1ns 2ns) ac 1" savecurrent=false}
C {gnd.sym} -50 20 0 0 {name=l1 lab=0}
C {capa.sym} 40 -20 0 0 {name=C1
m=1
value=1p
footprint=1206
device="ceramic capacitor"}
C {code_shown.sym} 100 -150 0 0 {name=s1 only_toplevel=false value=
"
.lib /home/srikrishna/Downloads/open_pdks/sky130/sky130A/libs.tech/ngspice/sky130.lib.spice tt
.ac dec 100 1Meg 10G
.control
  run
  * Plot Magnitude in dB (-3 dB will appear at ~159.15 MHz)
  plot vdb(vout)
  * Plot Phase in degrees (-45 deg will appear at ~159.15 MHz)
  let phase_deg = 180/PI * cph(vout)
  plot phase_deg
.endc

" }
C {lab_pin.sym} 40 -60 1 0 {name=vout sig_type=std_logic lab=vout}
C {lab_pin.sym} -140 -60 0 0 {name=vin1 sig_type=std_logic lab=vin
}
