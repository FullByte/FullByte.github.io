---
date: 2025-03-25
modified: 2025-12-09
description: Hafven-CNC-Notizen zu Einrichtung, QCAD, Estlcam, Fräsern und LinuxCNC-Befehlen.
tags:
- Tech
- Hardware
---

# CNC

## Getting Started Hafven CNC

Diese Checkliste gehört zur Einrichtung im Hafven, einschließlich Werkzeug 99 und dem Programm „XYZ Tastplatte“. Sie ersetzt nicht die dortige Einweisung. Referenzfahrt, Werkstücknullpunkt und Werkzeuglängenkorrektur sind unterschiedliche Schritte.

- [ ] **Alles anschalten** nach der Reihenfolge Beschriftung (Reminder: Karte besorgen [Schritt 5])

    ![CNC_Step1](_CNC_Step1.webp)

- [ ] **Rechner starten** und in LinuxCNC **Referenzfahrt** durchführen

    ![CNC_Step2](_CNC_Step2.0.webp)

    ![CNC_Step2](_CNC_Step2.1.webp)

- [ ] **Opferplatte** auflegen und **Werkstück** einspannen

    ![CNC_Step3](_CNC_Step3.webp)

- [ ] **Tastplatte** auflegen und **Messwerkzeug** einspannen (Werkzeug 99)

    ![CNC_Step4](_CNC_Step4.webp)

- [ ] Programm **XYZ Tastplatte** laufen lassen

    ![CNC_Step5](_CNC_Step5.webp)

- [ ] NGC **Datei laden** (auf M6 T1 achten und Anleitung folgen)

- [ ] **Notaus** im Blick behalten :D

    ![Notaus](_CNC_Notaus.webp)

## QCAD

### Installation 

Die QCAD-Testversion kann durch Entfernen der Professional-Erweiterungen als Community Edition verwendet werden. Die für die installierte Version angezeigte Liste ist maßgeblich. Das folgende Windows-Skript verschiebt bekannte Plugin-DLLs nach Bestätigung in einen Sicherungsordner, statt sie zu löschen. Zum Wiederherstellen QCAD schließen und die Dateien nach `plugins` zurückverschieben. Unter `Program Files` können dafür Administratorrechte erforderlich sein.

```ps1
$ErrorActionPreference = "Stop"

try {
    if (Get-Process -Name "qcad", "qcadcam" -ErrorAction SilentlyContinue) {
        throw "Bitte QCAD zuerst schliessen und das Skript erneut starten."
    }

    $eingabe = Read-Host "QCAD-Installationsordner eingeben (Ordner mit qcad.exe)"
    $installation = $eingabe.Trim().Trim('"')

    if (-not (Test-Path -LiteralPath $installation -PathType Container)) {
        throw "Der angegebene Ordner existiert nicht."
    }

    $installation = (Resolve-Path -LiteralPath $installation).Path
    $plugins = Join-Path $installation "plugins"

    if (-not (Test-Path -LiteralPath (Join-Path $installation "qcad.exe") -PathType Leaf)) {
        throw "Hier wurde keine qcad.exe gefunden. Bitte den Installationsordner angeben."
    }

    if (-not (Test-Path -LiteralPath $plugins -PathType Container)) {
        throw "Der plugins-Ordner wurde nicht gefunden."
    }

    $dateien = @(
        "qcadcadstd.dll"
        "qcadcavalier.dll"
        "qcaddbg.dll"
        "qcadmcp.dll"
        "qcadmodern.dll"
        "qcadpdf.dll"
        "qcadpolygon.dll"
        "qcadproj.dll"
        "qcadproscripts.dll"
        "qcadproxies.dll"
        "qcadrhi3d.dll"
        "qcadshp.dll"
        "qcadspatialindexpro.dll"
        "qcadtrace.dll"
        "qcadvcd.dll"
        "qcadwvg.dll"
    )

    $vorhanden = @(
        foreach ($datei in $dateien) {
            $quelle = Join-Path $plugins $datei
            if (Test-Path -LiteralPath $quelle -PathType Leaf) {
                $quelle
            } else {
                Write-Host "Nicht vorhanden: $datei"
            }
        }
    )

    if ($vorhanden.Count -eq 0) {
        Write-Host "Keine der aufgefuehrten Erweiterungen gefunden. Nichts geaendert."
    } else {
        Write-Host "`nInstallationsordner: $installation"
        Write-Host "Zu deaktivierende Dateien:"
        $vorhanden | ForEach-Object { Write-Host "  $_" }

        $bestaetigung = Read-Host "`nDiese Dateien sichern und deaktivieren? JA eingeben"

        if ($bestaetigung -ceq "JA") {
            $sicherung = Join-Path $installation (
                "Plugin-Sicherung-" + (Get-Date -Format "yyyyMMdd-HHmmssfff")
            )
            New-Item -ItemType Directory -Path $sicherung | Out-Null

            foreach ($quelle in $vorhanden) {
                Move-Item -LiteralPath $quelle -Destination $sicherung
            }

            Write-Host "`nErweiterungen deaktiviert. Du kannst QCAD jetzt starten."
            Write-Host "Sicherung: $sicherung"
        } else {
            Write-Host "Abgebrochen. Nichts geaendert."
        }
    }
} catch {
    Write-Host "`nAbgebrochen: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host "Falls bereits Dateien verschoben wurden, liegen sie im Plugin-Sicherungsordner."
}
```

### Tipps

- Rotieren: Objekte markiert lassen und Modifizieren → Rotieren wählen. (Tastenkürzel: R, dann O.)
- Verschieben: Objekte markieren und Modifizieren → Verschieben/Kopieren verwenden. Ausschneiden und Einfügen ist eine Alternative, erfordert aber ebenfalls einen passenden Bezugspunkt.


## EstlCAM

Link: <https://www.estlcam.de/>

Vorbereitung für Hafven:

Die verlinkten Dateien sind historische Voreinstellungen mit Versionsfeldern `11236` bzw. `12123`, nicht zwei identische Estlcam-12-Exporte. Nach dem Import die tatsächlich übernommenen Einstellungen und den erzeugten NGC-Code prüfen; neuere Estlcam-Versionen können andere Felder verwenden.

- [ ] In Estlcam unter Einstellungen/Grundeinstellungen LinuxCNC als CNC-Programm auswählen.
- [ ] Unter Einstellungen/CNC Programme auf "Einstellungen öffnen" klicken.
- [ ] CNC-Programm Voreinstellungen bzw. Postprozessor [ohne Werkzeugwechsel](_estlcamV12_Hafven_ohneWerkzeugwechsel.pp) bzw. [mit Werkzeugwechsel](_estlcamV12_Hafven_Werkzeugwechsel.pp) für die CNC-Fräse im Hafven laden.
- [ ] Nun muss sichergestellt werden, dass der Postprozessor auch dauerhaft hinterlegt ist. Hierzu nun auf "Einstellungen speichern" klicken und die Datei unter dem dort vorgeschlagenen
Verzeichnis speichern.

Hinweise:

- Die notierten 24.000 U/min sind kein allgemeiner Wert für jedes Werkzeug und Material.
- Werkstücknullpunkt und Werkzeuglänge nach der Hafven-Anleitung bestimmen.
- Vorschub, Drehzahl und Zustellung passend zu Werkzeug, Werkstoff und Maschine festlegen. Eine pauschale Reduktion auf 80 % oder eine Zustellung von 0,5–1× Werkzeugdurchmesser ist nicht für alle Fräser geeignet.
- Immer vor dem Export mit Vorschau und 3D-Darstellung prüfen – verdeckte Bereiche kontrollieren, Kollisionen erkennen.
- Zum Schluss "als CNC-Programm speichern"

Die Datei „ohne Werkzeugwechsel“ enthält trotzdem `M00` mit einer Aufforderung zum manuellen Werkzeugwechsel und endet mit `G28`. Die andere Datei verwendet `M06`. Außerdem enthält sie Kühlmittelzuordnungen (`M08` für Nebel und `M10`/`M11` für Flut), die nicht den Standard-LinuxCNC-Codes `M7`/`M8`/`M9` entsprechen. Diese Felder vor Verwendung mit der konkreten Hafven-Konfiguration abgleichen; die Dateien nicht als allgemein gültige LinuxCNC-Postprozessoren behandeln.

### Bedienung

Tastenkürzel anhand der Hilfe der installierten Estlcam-Version prüfen. CAM-Funktionen zum Erstellen einer Fräsbahn sind nicht mit den Bedienelementen der CNC-Steuerung gleichzusetzen. Für den Export „Als CNC-Programm speichern“ verwenden und anschließend den passenden LinuxCNC-Postprozessor kontrollieren.

### Teil Schnitt

Ausschnitte benötigen die gemessene Brettdicke und geeignete Anbindungspunkte, damit das Teil beim Freischneiden gehalten wird.

- "Teil" wählen und die geschlossene Außenkontur anklicken.
- Frästiefe prüfen (z.B. 18,4 mm bei gemessenen 18,0 mm Brettdicke und geeigneter Opferplatte.)
- Anbindungslänge und Höhe einstellen; die hier besprochenen 8 mm Länge und 3 mm Höhe statt „Voll“ waren projektbezogene Werte.
- "Anbinden" wählen und die gewünschten Stellen auf der Fräsbahn anklicken.

## Fräser

Liste alle Fräser, die ich aktuell nutze.

### Fasenfräser

- **Anwendung**: Fasen und Entgraten; die abgebildeten Werkzeuge haben eine konische Spitze, keinen Rundungsradius.
- **Bezeichnung**: ECP3F-Fasenfräser. „R60“ im Artikelnamen bezeichnet hier laut Abbildung den Spitzenwinkel von 60°, nicht einen Radius von 60 mm.

| Item           | Quantity | D(mm) | L(mm) | Winkel (°) | Image                              |
|----------------|----------|-------|-------|----|---------------------------------------------|
| ECP3F-D4.0-R60 | 2        | 4     | 50    | 60 | ![ECP3F-D4.0-R60](_CNC_ECP3F-D4.0-R60.webp)  |
| ECP3F-D6.0-R60 | 2        | 6     | 50    | 60 | ![ECP3F-D6.0-R60 ](_CNC_ECP3F-D6.0-R60.webp) |

Die folgende historisch benannte Bilddatei zeigt ebenfalls Fasenfräser und deren Maßtabelle:

![Fasenfräser: Durchmesser, Länge und Spitzenwinkel](_CNC_Kugelkopffräser.webp)

### Kugelkopffräser

- **Anwendung**: 3D-Kontur- und Flächen-Finishing mittlerer Detailstufe in Holz, Kunststoffen und NE-Metallen; sanftes Glätten von Konturen und Ecken.
- **Bezeichnung**: Kegel-Kugelkopffräser; Werkstoff und Beschichtung anhand der tatsächlichen Werkzeugdaten prüfen.

| Item         | Quantity | D laut Bezeichnung (mm) | L laut Notiz (mm) | Spitzenradius (mm) | Image |
|--------------|----------|-------------------------|-------------------|--------------------|-------|
| R0.25-15-D4  | 2        | 4                       | 15                | 0,25               | ![R0.25-15-D4](_CNC_R0.25-15-D4.webp) |
| R1.0-30.5-D6 | 2        | 6                       | 30                | 1,00               | ![R1.0-30.5-D6](_CNC_R1.0-30.5-D6.webp) |

Bei „R1.0-30.5-D6“ weicht die notierte Länge 30 mm von der Artikelbezeichnung ab. Vor Übernahme in die Werkzeugtabelle messen und klären, ob Schneidenlänge oder Gesamtlänge gemeint ist.

### 2-schneidiger Spiralfräser

- **Anwendung**: Nuten, Taschen und Kantenbearbeitung in Holz, MDF und beschichteten Platten. Down-Cut drückt die Späne nach unten und kann die Oberkante sauber halten; in tiefen Nuten ist die Spanabfuhr deshalb besonders zu beachten.
- **Bezeichnung**: 2-schneidiger Down-Cut-Spiralfräser; Beschichtung und Eignung anhand der Werkzeugdaten prüfen.

| Item            | Quantity | D(mm) | L(mm) | Image                                        |
|-----------------|----------|-------|-------|----------------------------------------------|
| DWD2F-D4.0-L22  | 2        | 4     | 22    | ![DWD2F-D4.0-L22](_CNC_DWD2F-D4.0-L22.webp)   |
| DWD2F-D6.0-L24  | 2        | 6     | 24    | ![DWD2F-D6.0-L24](_CNC_DWD2F-D6.0-L24.webp)   |
| DWD2F-D8.0-L32  | 2        | 8     | 32    | ![DWD2F-D8.0-L32 ](_CNC_DWD2F-D8.0-L32.webp)  |
| DWD2F-D10.0-L32 | 1        | 10    | 32    | ![DWD2F-D10.0-L32](_CNC_DWD2F-D10.0-L32.webp) |
| NoName          | 8        | 3,175 | 17    |                                              |

![Spiralfräser](_CNC_Spiralfräser_DWD2F.webp)

### 4-schneidiger Spiralfräser

- **Anwendung**: Die Eignung für Holz, Kunststoff oder Metall hängt von Geometrie, Werkstoff und Beschichtung ab, nicht nur von der Schneidenzahl. Mehr Schneiden lassen bei gleichem Durchmesser weniger Platz für die Spanabfuhr.

Die aufgezeichnete Bezeichnung `DWD2F-D4.0-L22` passt weder zur angegebenen Schneidenzahl noch zu den notierten Maßen 6 × 13 mm. Das Werkzeug vor Verwendung identifizieren:

| Item           | Quantity | D(mm) | L(mm) |
|----------------|----------|-------|-------|
| Ungeklärt     | 1        | 6     | 13    |

## G Codes

Wichtige [LinuxCNC-G-Codes](https://linuxcnc.org/docs/stable/html/gcode/g-code.html) und [M-Codes](https://linuxcnc.org/docs/stable/html/gcode/m-code.html), keine HAL-Befehle:

| Befehl             | Beschreibung                     | Beispiel                              |
|--------------------|----------------------------------|---------------------------------------|
| `Txx M6`           | Werkzeug auswählen und wechseln; Ablauf ist maschinenabhängig | `T3 M6` |
| `G43`              | Werkzeuglängenkorrektur aktivieren; `M6` allein ändert sie nicht | `G43 H3` |
| `G28` / `G30`      | Gespeicherte Maschinenposition anfahren, keine Referenzfahrt | `G28` |
| `M3` / `M5`        | Spindel im Uhrzeigersinn starten / stoppen | `M3 S12000` / `M5` |
| `G10 L20 P1 Z0`    | G54-Z-Offset so berechnen, dass die aktuelle Position Z=0 erhält | `G10 L20 P1 Z0` |

Die Beispiele erklären die Syntax und sind keine vollständigen Maschinenprogramme. `G28 X0 Y0` fährt zunächst über eine Zwischenposition im aktiven Koordinaten- und Distanzmodus; es bedeutet nicht einfach „sicher nach Hause fahren“.

## Examples

- [EstlCAM LinuxCNC Tic Tac Toe](_EstlCAM_LinuxCNC_Tic_Tac_Toe.zip)

## Buy stuff

- <https://www.sorotec.de/shop/>
- <https://dreanique.de.aliexpress.com/store/2166082>
