<div align="center">
  <img src="./docs/assets/lagzero-logo.svg" alt="LAG|ZERØ Logo" width="88" height="88" />
  <h1>LAG|ZERØ STICK STUDIO</h1>
  <p><strong>TESTED. MEASURED. OPTIMIZED.</strong></p>
  <p>Natives Windows Präzisionswerkzeug für 8000 Hz Controller Telemetrie, Jitter Benchmarks, Antwortkurven, Aim Training, OBS Stream Overlays und GameSir 8K Onboard Sync.</p>

  <p>
    <a href="https://github.com/ademtasdemir-dev/lagzero-stick-studio/releases/latest">
      <img src="https://img.shields.io/github/v/release/ademtasdemir-dev/lagzero-stick-studio?style=for-the-badge&color=F43F5E&label=DOWNLOAD" alt="Download Release" />
    </a>
    <a href="https://discord.gg/wUFMj2dGX8">
      <img src="https://img.shields.io/badge/DISCORD-LAG%7CZER%C3%98%20COMMUNITY-5865F2?style=for-the-badge&logo=discord&logoColor=white" alt="LAG|ZERØ Discord" />
    </a>
    <img src="https://img.shields.io/badge/QUALITY-LAG%7CZER%C3%98%20VERIFIED-10B981?style=for-the-badge" alt="LAG|ZERØ VERIFIED" />
  </p>
</div>

---

## Direkter Download (Windows 10 / 11 x64)

Eigenständiger Windows Installer inklusive `.NET 10` Windows Desktop Runtime, eigenem `LAG|ZERØ` App Icon, Windows Startmenü Eintrag, optionaler Desktop Verknüpfung und sauberem Uninstaller. Keine Admin Rechte, kein Kontozwang, 0 % Hintergrundlast im Spielbetrieb.

* **Setup EXE:** [`LAGZERO-Stick-Studio-Setup-x64-v1.0.0.exe`](https://github.com/ademtasdemir-dev/lagzero-stick-studio/releases/download/v1.0.0/LAGZERO-Stick-Studio-Setup-x64-v1.0.0.exe) (`43,90 MB`, Self Contained)
* **SHA 256:** `EF41899E58F783932FD4BB41BC8626A4295A7713DAC4C2D031446B2CC0811A3F`
* **Community & Support:** [LAG|ZERØ Discord Server beitreten](https://discord.gg/wUFMj2dGX8)

---

## Funktionen im Überblick

### Universal Engine (100 % aller Windows Controller)
Funktioniert sofort mit GameSir, Razer Wolverine, Xbox, Sony DualSense, Flydigi und jedem XInput/HID Controller:
* **16 Bit Dual Stick Oszilloskop:** Echtzeit Rohdaten über Win32 Raw Input (`WM_INPUT`) & XInput 1.4, Analog Trigger Balken und Live Tastenmatrix.
* **Circularity & Drift Audit:** 72 Sektor 360 Grad Rundlaufmessung mit exaktem Circularity Error (%) und automatischer Totzonen Empfehlung.
* **8000 Hz Polling & Jitter Benchmark:** Dedizierter High Priority Worker mit `QueryPerformanceCounter` (Ø/Min/Max Hz, Ø ms, 1% & 5% Ausreißer, Stabilitätsindex, Verlauf, Histogramm, CSV/JSON Export mit `LAG|ZERØ VERIFIED` Siegel).
* **Kurven Studio:** High DPI Canvas2D Kurveneditor (kubisch monotone Splines), Live Fadenkreuz, lineare Ghost Kurve und offline `SLR1:` CRC16 Share Codes.
* **Präzisions Aim & Tracking Labor:** 3 Tracking Drills (*Smooth Track*, *Reactive Strafe*, *Micro Flick*) mit objektivem A/B Kurven Vergleich (*Time on Target %*, *Ø Fehler px*, *längster Hold*, *Slips/min*) und CSV Export.
* **Profil Tresor & Diff:** Unbegrenzte lokale Profile mit atomarer JSON Speicherung (`%APPDATA%\LAGZERO_StickStudio\profiles\`) und Parameter Vergleich.
* **LAG|ZERØ OBS Overlay Studio:** Lokaler `127.0.0.1:47890` WebSocket Server (Standard AUS) für transparente 60 FPS OBS Browser Sources im Carbon/Silber/Rot/Indigo Look.
* **Optionaler Spiel Profil Wächter:** Standardmäßig AUS (`0,0 %` Last); wechselt Profile bei Spielstart und erfasst lokale Spielzeit.

### GameSir 8K Onboard Sync (`VID_3537`, 64 Byte `UsagePage 0xFFF0`)
* Direktes Lesen & Schreiben der Hardware Slots 1 bis 4 für unterstützte GameSir G7 Pro 8K PC Varianten (`PID 0x10B7`, `0x10B9`, `0x10C7`, `0x10C5`, `0x1032`, `0x1034`, `0x0913` u. a.).
* **Fail Closed Schutz:** Verpflichtendes Pre Write Rohdaten Backup (`%APPDATA%\LAGZERO_StickStudio\hardware_backups\`), 25 ms Paket Pacing, Byte für Byte Rücklese Prüfung (**Verify after Write**) und automatischer Rollback bei Abweichung.

---

## Selbst bauen & testen

```powershell
cd src\StickLabs.UI
npm install
npm run build
cd ..\..

dotnet restore LagZeroStickStudio.sln
dotnet build LagZeroStickStudio.sln -c Release
dotnet test tests\StickLabs.Core.Tests\StickLabs.Core.Tests.csproj -c Release

dotnet publish src\StickLabs.Host\StickLabs.Host.csproj -c Release -r win-x64 --self-contained true -o publish\win-x64
& "$env:LOCALAPPDATA\Programs\Inno Setup 6\ISCC.exe" installer\LagZeroStickStudio.iss
```

---

## Community & Lizenz

* **Discord:** https://discord.gg/wUFMj2dGX8
* **Lizenz:** [MIT Lizenz](./LICENSE) · **LAG|ZERØ**
