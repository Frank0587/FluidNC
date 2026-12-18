; ==== Auftrag ====
; Projekt: test_kreis
; Teil: DXF-Form · Segment 1 / 1
; Maschine: SP_HotWire (Portalbreite 900 mm)
; Blocklage: Abstand zum Portal 20 mm (linkes Portal)
;
; ==== HotWing 4-Achs Heißdraht G-Code ====
; Achsen: L=XY  R=AZ
; Punkte pro Profil: 241  Vorschub: 200 mm/min
; erzeugt: 2026-12-13T13:28:36.262Z
G21 ; mm
G90 ; absolut
; Werkstoff: eps — Vorschub und Drahtheizung beziehen sich auf diesen Werkstoff
; Drahtheizung: 100 % (konstant während des Schnitts)
M3 S1000 ; Drahtheizung EIN
; --- DXF-Form (INNEN/AUSSEN) ---
G0 X0.000 Y0.000 A0.000 Z0.000 ; Start am Maschinennullpunkt (hinten/unten)
; --- Aufheizphase (einmalig): bei 10 mm auf 3 s aufheizen ---
G0 Y10.000 Z10.000 ; auf Aufheizhöhe hochfahren
G4 P3 ; aufheizen
G0 X0.000 Y30.868 A0.000 Z30.868 ; hoch auf Höhe der EL-Verlängerung
G93 ; Inverse Time: F = 1 / Blockdauer (1/min)
G1 X9.400 Y30.868 A9.400 Z30.868 F21.277 ; horizontal durch den Abstand hinten zur Form (Schnittvorschub) · 2.82 s
G1 X9.400 Y29.372 A9.400 Z29.372 F133.690 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.45 s
G1 X9.400 Y28.916 A9.400 Z28.916 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y28.461 A9.400 Z28.461 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y28.005 A9.400 Z28.005 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y27.549 A9.400 Z27.549 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y27.093 A9.400 Z27.093 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y26.637 A9.400 Z26.637 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y26.182 A9.400 Z26.182 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y25.726 A9.400 Z25.726 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y25.270 A9.400 Z25.270 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y24.814 A9.400 Z24.814 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y24.358 A9.400 Z24.358 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y23.902 A9.400 Z23.902 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y23.447 A9.400 Z23.447 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y22.991 A9.400 Z22.991 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y22.535 A9.400 Z22.535 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y22.079 A9.400 Z22.079 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y21.623 A9.400 Z21.623 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y21.168 A9.400 Z21.168 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y20.712 A9.400 Z20.712 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y20.256 A9.400 Z20.256 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y19.800 A9.400 Z19.800 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y19.344 A9.400 Z19.344 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y18.888 A9.400 Z18.888 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y18.433 A9.400 Z18.433 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y17.977 A9.400 Z17.977 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y17.521 A9.400 Z17.521 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y17.065 A9.400 Z17.065 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y16.609 A9.400 Z16.609 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y16.154 A9.400 Z16.154 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y15.698 A9.400 Z15.698 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y15.242 A9.400 Z15.242 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y14.786 A9.400 Z14.786 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y14.330 A9.400 Z14.330 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y13.874 A9.400 Z13.874 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y13.419 A9.400 Z13.419 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y12.963 A9.400 Z12.963 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y12.507 A9.400 Z12.507 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y12.051 A9.400 Z12.051 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y11.595 A9.400 Z11.595 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y11.140 A9.400 Z11.140 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y10.684 A9.400 Z10.684 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y10.228 A9.400 Z10.228 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y9.400 A9.400 Z9.400 F241.546 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.25 s
G1 X11.140 Y9.400 A11.140 Z9.400 F114.943 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.52 s
G1 X11.595 Y9.400 A11.595 Z9.400 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X12.051 Y9.400 A12.051 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X12.507 Y9.400 A12.507 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X12.963 Y9.400 A12.963 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X13.419 Y9.400 A13.419 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X13.874 Y9.400 A13.874 Z9.400 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X14.330 Y9.400 A14.330 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X14.786 Y9.400 A14.786 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X15.242 Y9.400 A15.242 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X15.698 Y9.400 A15.698 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X16.154 Y9.400 A16.154 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X16.609 Y9.400 A16.609 Z9.400 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X17.065 Y9.400 A17.065 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X17.521 Y9.400 A17.521 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X17.977 Y9.400 A17.977 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X18.433 Y9.400 A18.433 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X18.888 Y9.400 A18.888 Z9.400 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X19.344 Y9.400 A19.344 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X19.800 Y9.400 A19.800 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X20.256 Y9.400 A20.256 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X20.712 Y9.400 A20.712 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X21.168 Y9.400 A21.168 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X21.623 Y9.400 A21.623 Z9.400 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X22.079 Y9.400 A22.079 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X22.535 Y9.400 A22.535 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X22.991 Y9.400 A22.991 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X23.447 Y9.400 A23.447 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X23.902 Y9.400 A23.902 Z9.400 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X24.358 Y9.400 A24.358 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X24.814 Y9.400 A24.814 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X25.270 Y9.400 A25.270 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X25.726 Y9.400 A25.726 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X26.182 Y9.400 A26.182 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X26.637 Y9.400 A26.637 Z9.400 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X27.093 Y9.400 A27.093 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X27.549 Y9.400 A27.549 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X28.005 Y9.400 A28.005 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X28.461 Y9.400 A28.461 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X28.916 Y9.400 A28.916 Z9.400 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X29.372 Y9.400 A29.372 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X29.828 Y9.400 A29.828 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X30.284 Y9.400 A30.284 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X30.740 Y9.400 A30.740 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X31.196 Y9.400 A31.196 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X31.651 Y9.400 A31.651 Z9.400 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X32.107 Y9.400 A32.107 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X32.563 Y9.400 A32.563 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X33.019 Y9.400 A33.019 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X33.475 Y9.400 A33.475 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X33.930 Y9.400 A33.930 Z9.400 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X34.386 Y9.400 A34.386 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X34.842 Y9.400 A34.842 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X35.298 Y9.400 A35.298 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X35.754 Y9.400 A35.754 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X36.209 Y9.400 A36.209 Z9.400 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X36.665 Y9.400 A36.665 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X37.121 Y9.400 A37.121 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X37.577 Y9.400 A37.577 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X38.033 Y9.400 A38.033 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X38.489 Y9.400 A38.489 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X38.944 Y9.400 A38.944 Z9.400 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X39.400 Y9.400 A39.400 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X39.856 Y9.400 A39.856 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X40.312 Y9.400 A40.312 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X40.768 Y9.400 A40.768 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X41.223 Y9.400 A41.223 Z9.400 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X41.679 Y9.400 A41.679 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X42.135 Y9.400 A42.135 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X42.591 Y9.400 A42.591 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X43.047 Y9.400 A43.047 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X43.503 Y9.400 A43.503 Z9.400 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X43.958 Y9.400 A43.958 Z9.400 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y9.400 A44.802 Z9.400 F236.967 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.25 s
G1 X44.802 Y11.124 A44.802 Z11.124 F116.009 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.52 s
G1 X44.802 Y11.579 A44.802 Z11.579 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y12.035 A44.802 Z12.035 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y12.491 A44.802 Z12.491 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y12.947 A44.802 Z12.947 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y13.403 A44.802 Z13.403 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y13.859 A44.802 Z13.859 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y14.314 A44.802 Z14.314 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y14.770 A44.802 Z14.770 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y15.226 A44.802 Z15.226 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y15.682 A44.802 Z15.682 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y16.138 A44.802 Z16.138 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y16.593 A44.802 Z16.593 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y17.049 A44.802 Z17.049 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y17.505 A44.802 Z17.505 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y17.961 A44.802 Z17.961 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y18.417 A44.802 Z18.417 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y18.873 A44.802 Z18.873 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y19.328 A44.802 Z19.328 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y19.784 A44.802 Z19.784 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y20.240 A44.802 Z20.240 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y20.696 A44.802 Z20.696 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y21.152 A44.802 Z21.152 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y21.607 A44.802 Z21.607 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y22.063 A44.802 Z22.063 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y22.519 A44.802 Z22.519 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y22.975 A44.802 Z22.975 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y23.431 A44.802 Z23.431 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y23.887 A44.802 Z23.887 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y24.342 A44.802 Z24.342 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y24.798 A44.802 Z24.798 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y25.254 A44.802 Z25.254 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y25.710 A44.802 Z25.710 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y26.166 A44.802 Z26.166 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y26.621 A44.802 Z26.621 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y27.077 A44.802 Z27.077 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y27.533 A44.802 Z27.533 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y27.989 A44.802 Z27.989 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y28.445 A44.802 Z28.445 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y28.901 A44.802 Z28.901 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y29.356 A44.802 Z29.356 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y29.812 A44.802 Z29.812 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X44.802 Y30.868 A44.802 Z30.868 F189.394 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.32 s
G1 X43.746 Y30.868 A43.746 Z30.868 F189.394 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.32 s
G1 X43.291 Y30.868 A43.291 Z30.868 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X42.835 Y30.868 A42.835 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X42.379 Y30.868 A42.379 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X41.923 Y30.868 A41.923 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X41.467 Y30.868 A41.467 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X41.011 Y30.868 A41.011 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X40.556 Y30.868 A40.556 Z30.868 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X40.100 Y30.868 A40.100 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X39.644 Y30.868 A39.644 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X39.188 Y30.868 A39.188 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X38.732 Y30.868 A38.732 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X38.277 Y30.868 A38.277 Z30.868 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X37.821 Y30.868 A37.821 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X37.365 Y30.868 A37.365 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X36.909 Y30.868 A36.909 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X36.453 Y30.868 A36.453 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X35.997 Y30.868 A35.997 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X35.542 Y30.868 A35.542 Z30.868 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X35.086 Y30.868 A35.086 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X34.630 Y30.868 A34.630 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X34.174 Y30.868 A34.174 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X33.718 Y30.868 A33.718 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X33.263 Y30.868 A33.263 Z30.868 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X32.807 Y30.868 A32.807 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X32.351 Y30.868 A32.351 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X31.895 Y30.868 A31.895 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X31.439 Y30.868 A31.439 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X30.983 Y30.868 A30.983 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X30.528 Y30.868 A30.528 Z30.868 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X30.072 Y30.868 A30.072 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X29.616 Y30.868 A29.616 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X29.160 Y30.868 A29.160 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X28.704 Y30.868 A28.704 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X28.249 Y30.868 A28.249 Z30.868 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X27.793 Y30.868 A27.793 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X27.337 Y30.868 A27.337 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X26.881 Y30.868 A26.881 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X26.425 Y30.868 A26.425 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X25.970 Y30.868 A25.970 Z30.868 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X25.514 Y30.868 A25.514 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X25.058 Y30.868 A25.058 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X24.602 Y30.868 A24.602 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X24.146 Y30.868 A24.146 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X23.690 Y30.868 A23.690 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X23.235 Y30.868 A23.235 Z30.868 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X22.779 Y30.868 A22.779 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X22.323 Y30.868 A22.323 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X21.867 Y30.868 A21.867 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X21.411 Y30.868 A21.411 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X20.956 Y30.868 A20.956 Z30.868 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X20.500 Y30.868 A20.500 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X20.044 Y30.868 A20.044 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X19.588 Y30.868 A19.588 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X19.132 Y30.868 A19.132 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X18.676 Y30.868 A18.676 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X18.221 Y30.868 A18.221 Z30.868 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X17.765 Y30.868 A17.765 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X17.309 Y30.868 A17.309 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X16.853 Y30.868 A16.853 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X16.397 Y30.868 A16.397 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X15.942 Y30.868 A15.942 Z30.868 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X15.486 Y30.868 A15.486 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X15.030 Y30.868 A15.030 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X14.574 Y30.868 A14.574 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X14.118 Y30.868 A14.118 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X13.662 Y30.868 A13.662 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X13.207 Y30.868 A13.207 Z30.868 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X12.751 Y30.868 A12.751 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X12.295 Y30.868 A12.295 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X11.839 Y30.868 A11.839 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X11.383 Y30.868 A11.383 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X10.928 Y30.868 A10.928 Z30.868 F439.560 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X10.472 Y30.868 A10.472 Z30.868 F438.596 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.14 s
G1 X9.400 Y30.868 A9.400 Z30.868 F186.567 ; Portal XY=200 ZA=200, Werkstück innen=200 außen=200 mm/min · 0.32 s
G1 X0.000 Y30.868 A0.000 Z30.868 F21.277
; horizontal durch den Abstand hinten zum hinteren Blockende (Schnittvorschub) · 2.82 s
G1 X0.000 Y0.000 A0.000 Z0.000 F6.47920 ; vertikal auf Null (außerhalb Block) · 9.26 s
M5 ; Drahtheizung AUS
G94 ; zurück auf Vorschub in mm/min
M2 ; Ende