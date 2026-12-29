v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 0 0 70 0 {lab=#net1}
N -120 -120 -120 -60 {lab=VP}
N -120 -120 160 -120 {lab=VP}
N 160 -120 160 -60 {lab=VP}
N -120 60 -120 90 {lab=VN}
N -120 90 160 90 {lab=VN}
N 160 60 160 90 {lab=VN}
N -120 -150 -120 -120 {lab=VP}
N -120 90 -120 120 {lab=VN}
C {CMOS_Inverter.sym} -190 120 0 0 {name=x1}
C {CMOS_Inverter.sym} 90 120 0 0 {name=x2}
C {ipin.sym} -210 0 0 0 {name=p1 lab=A}
C {iopin.sym} -120 -150 3 0 {name=p2 lab=VP}
C {iopin.sym} -120 120 1 0 {name=p3 lab=VN}
C {opin.sym} 280 0 0 0 {name=p4 lab=Y}
