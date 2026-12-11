# FigUI-Plugin: INA226-Monitor

Schreibgeschütztes FigUI-Plugin zur Anzeige von Strom und Busspannung des FluidNC-INA226-Monitors.

## Voraussetzungen

- FigUI mit Plugin-Unterstützung.
- FluidNC mit konfiguriertem Abschnitt `ina226:` und I²C-Bus `i2c0:`.
- Der INA226 wird erkannt und sendet regelmäßig eine `HotWire`-Meldung in diesem Format:
  `[MSG:HotWire: 1.23 A | 24.56 V]`

Das Plugin abonniert FigUIs WebSocket-Ereignis `line` und sendet keine Befehle an die Maschine. Wenn 3,5 Sekunden lang keine neue INA226-Meldung ankommt, markiert es die Messwerte als veraltet.

## Installation

In FigUI **Plugins → Add** öffnen und diesen Ordner `ina226-monitor` auswählen. Alternativ den Ordner nach `/sd/plugins/` auf der Steuerung kopieren und die Plugin-Liste aktualisieren.
