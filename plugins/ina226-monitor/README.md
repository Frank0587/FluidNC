# FigUI-Plugin: INA226-Monitor

Schreibgeschütztes FigUI-Plugin zur Anzeige von Strom, gemessener Eingangsspannung und berechneter Ausgangsspannung des FluidNC-INA226-Monitors.

## Voraussetzungen

- FigUI mit Plugin-Unterstützung.
- FluidNC mit konfiguriertem Abschnitt `ina226:`, I²C-Bus `i2c0:` und dem lesenden Befehl `$INA226`.
- Der INA226 wird erkannt und liefert auf `$INA226` eine Antwort in diesem Format:
  `[MSG:HotWire: 24.34 V in | 12.28 V out | 1.23 A avg | 2.54 A eff]`
  Die erste Spannung ist die gemessene Eingangsspannung und die zweite die berechnete Ausgangsspannung (`Eingangsspannung * PWM-Faktor`). Der Mittelwert (`A avg`) stammt vom Sensor. Der Effektivstrom (`A eff`) wird als `I_avg / sqrt(PWM-Faktor)` berechnet. 

Das Plugin fragt `$INA226` einmal pro Sekunde über FigUIs HTTP-Abfrage-API ab. Der Befehl liest nur die aktuellen Messwerte und gibt sie nur an den anfragenden Client zurück; er steuert die Maschine nicht und funktioniert auch während der Ausführung eines G-Code-Programms. Wenn 3,5 Sekunden lang keine aktuelle Antwort ankommt, markiert das Plugin die Messwerte als veraltet.

## Installation

In FigUI **Plugins → Add** öffnen und diesen Ordner `ina226-monitor` auswählen. Alternativ den Ordner nach `/sd/plugins/` auf der Steuerung kopieren und die Plugin-Liste aktualisieren.
