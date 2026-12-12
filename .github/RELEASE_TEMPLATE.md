# Classroom Guard @VERSION@

Plugin for Veyon: the teacher restricts internet, USB storage, webcams and audio on the student
computers from the Veyon Master.
Plugin für Veyon: Die Lehrkraft schränkt Internet, USB-Speicher, Webcams und Audio auf den
Schüler-PCs vom Veyon Master aus ein.

## Which file? / Welche Datei?

| Veyon | File / Datei |
|-------|--------------|
| 4.11.x | `classroom-guard-qt6-v411.dll` |
| 4.9.x and 4.10.x | `classroom-guard-qt6.dll` |

Windows 64-bit, Veyon 4.9 or newer (Qt 6). / Windows 64 Bit, Veyon 4.9 oder neuer (Qt 6).

## Install / Installation

1. Copy **one** matching DLL to `C:\Program Files\Veyon\plugins\` on **every** computer (students and
   teacher); remove older `classroom-guard-*.dll` / `internet-guard-*.dll` there.
   **Eine** passende DLL auf **jedem** Computer (Schüler und Lehrer) dorthin kopieren; ältere
   `classroom-guard-*.dll` / `internet-guard-*.dll` löschen.
2. Restart Veyon: the service on the students (`Restart-Service VeyonService`), the Master on the teacher.
   Veyon neu starten: den Dienst bei den Schülern, den Master beim Lehrer.

Try it on one computer first. Details: [README](../../blob/main/README.md).
Bitte zuerst an einem Computer ausprobieren.

## Changes / Änderungen

@CHANGELOG@

## SHA-256

```
@SHA256@
```

License: GPL-2.0-or-later.
