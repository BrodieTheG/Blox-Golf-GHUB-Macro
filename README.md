# ⛳ BloxGolf-SwingMacro

![Version](https://img.shields.io/badge/version-1.0.1-brightgreen)
![Platform](https://img.shields.io/badge/platform-Windows-blue)
![Language](https://img.shields.io/badge/language-Lua-purple)
![Software](https://img.shields.io/badge/software-Logitech%20G%20HUB-00B8FC)
![Status](https://img.shields.io/badge/status-Stable-brightgreen)

A precision golf swing macro designed for Blox Golf on Roblox using Logitech G HUB and Lua scripting.

The macro delivers four independently calibrated power presets with controlled backswing distances, forward swing velocities, and precise mouse movements.

## 🚀 Features

- Four calibrated swing power presets.
- Universal club compatibility without manual mode switching.
- Improved backswing accuracy.
- Independently calibrated forward swing velocities.
- Optimized quarter-power swing mechanics.
- Automated mouse-button control.
- Detailed diagnostic logging.
- Automatic error recovery.
- Protection against overlapping macro executions.
- No external software required beyond Logitech G HUB.

## 🎮 Controls

| Mouse Button | Target Power |
|---|---:|
| G4 | 100% |
| G5 | 70% |
| G7 | 50% |
| G8 | 25% |

## ⚙️ Swing Calibration

Each power preset has been individually calibrated to improve swing accuracy and contact consistency.

| Setting | 100% | 70% | 50% | 25% |
|---|---:|---:|---:|---:|
| Backswing Distance | 400 | 203 | 155 | 90 |
| Forward Distance | 450 | 203 | 155 | 90 |
| Forward Increment | 50 | 30 | 30 | 18 |
| Forward Delay | 2 ms | 5 ms | 5 ms | 5 ms |
| Backswing Hold | 1000 ms | 1000 ms | 1000 ms | 1000 ms |

Forward swing velocity plays an important role in determining ball distance. Each preset uses independently calibrated movement settings to improve performance.

## 📥 Installation

1. Download and install Logitech G HUB.
2. Download the latest Lua script from this repository.
3. Open Logitech G HUB.
4. Select your mouse and create or select a profile.
5. Disable On-Board Memory Mode.
6. Open the profile's scripting editor.
7. Create a new Lua script.
8. Paste the downloaded script into the editor.
9. Save and activate the profile.
10. Launch Blox Golf and use the assigned mouse buttons.

## 🖱️ Recommended Settings

| Setting | Recommendation |
|---|---|
| Mouse Polling Rate | 1000 Hz, if supported |
| DPI | Fixed |
| DPI Switching | Disabled |
| Windows Pointer Acceleration | Disabled |
| G HUB Profile | Persistent |
| On-Board Memory Mode | Disabled |
| Roblox Graphics Mode | Manual |
| Roblox FPS | Stable |
| Camera Sensitivity | Fixed |

Changing your mouse sensitivity or game settings may require recalibration.

## 🔧 Technical Overview

The macro uses Logitech G HUB's native Lua scripting API.

Supported functions include:

- `MoveMouseRelative()`
- `PressMouseButton()`
- `ReleaseMouseButton()`
- `GetMousePosition()`
- `GetRunningTime()`
- `EnablePrimaryMouseButtonEvents()`
- `OutputLogMessage()`
- `ClearLog()`
- `Sleep()`

The script features separate full-power and partial-power swing engines, allowing individual presets to be adjusted without affecting the others.

## 📊 Diagnostic Logging

The script automatically records:

- Selected power preset.
- Commanded backswing distance.
- Measured cursor displacement.
- Cursor return error.
- Forward swing duration.
- Script execution errors.

These diagnostics help identify inconsistencies and simplify future calibration.

## 📝 Changelog

### v1.0.1 — Universal Precision Update

**Added**

- Universal swing compatibility.
- Single-command partial-power backswing engine.
- Independent forward swing calibration.
- Detailed diagnostic logging.
- Macro execution protection.
- Automatic error recovery.

**Improved**

- 70% and 50% swing consistency.
- 25% swing registration.
- Forward swing precision.
- Mouse-button initialization.
- Overall script structure.

**Fixed**

- Inconsistent quarter-power movement increments.
- Excessive full-power follow-through.
- Alignment edge warnings experienced with certain irons.
- Several partial-power swing registration issues.

### v1.0.0 — Initial Release

- Introduced four power presets.
- Implemented automated backswing and forward swing mechanics.
- Added Logitech G HUB mouse-button integration.
- Established initial power calibration.

## 🗺️ Roadmap

- [x] Full-power swing.
- [x] 70% power preset.
- [x] 50% power preset.
- [x] 25% power preset.
- [x] Universal club compatibility.
- [x] Precision swing engine.
- [x] Diagnostic logging.
- [ ] Additional customizable power presets.
- [ ] Dedicated putting mode.
- [ ] User-friendly calibration system.
- [ ] Additional mouse compatibility testing.

## ⚠️ Disclaimer

This project is provided for educational and personal use. Check Roblox and Blox Golf's rules regarding macros and automation before using it.

Performance may vary depending on hardware, sensitivity, frame rate, and game updates. Logitech G HUB cannot directly read the game's power meter or verify shot outcomes.

This project is not affiliated with Roblox, Logitech, or the developers of Blox Golf.

---

**BloxGolf-SwingMacro | v1.0.1 Stable**
