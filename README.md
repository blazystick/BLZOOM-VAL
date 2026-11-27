<div align="center">

# BLZOOM

**A lightweight, real-time screen zoom utility for Windows.**

[![Platform](https://img.shields.io/badge/platform-Windows%2010%2F11-0078D4?style=for-the-badge)](https://www.microsoft.com/windows)
[![Python](https://img.shields.io/badge/Python-3.10%2B-3776AB?style=for-the-badge&logo=python&logoColor=white)](https://www.python.org/)
[![Version](https://img.shields.io/badge/version-1.0.0-8A2BE2?style=for-the-badge)]()

</div>

BLZOOM is a desktop magnification tool designed for precise, quick screen zooming. It uses DXcam for screen capture, OpenCV for image processing, and a PySide6 interface.

> **Note:** BLZOOM is an external screen utility. It does not modify Valorant game files or promise compatibility with every game mode or system configuration. Use it in accordance with Riot Games' terms and policies.

## Features

- Smooth, crosshair-centered screen magnification
- Adjustable zoom from **1.25× to 5.0×**
- Capture target adapts to the display refresh rate (30–240 FPS cap)
- Optional mouse-speed reduction while zoom is active, with restoration afterward
- System tray support and configurable panel hotkey
- Turkish and English interface
- Multiple interface themes

## Quick Controls

| Action | Default control |
|---|---|
| Toggle zoom | Press **Shift twice** quickly |
| Change zoom level | Hold **Shift** and scroll the mouse wheel |
| Toggle the control panel | **F2** (configurable in settings) |

## Requirements

- Windows 10 or Windows 11, 64-bit
- Python 3.10 or newer (64-bit recommended)
- A compatible NVIDIA/Windows graphics capture environment for DXcam

## Run from source

1. Install 64-bit Python and make sure `python` works in Command Prompt.
2. Download or clone this repository.
3. Open a terminal in the project folder.
4. Run:

```bat
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
python blzoom.py
```

## Build the EXE

Double-click `build.bat`. The script installs the build dependencies and creates a windowed executable in:

```
dist\BLZOOM.exe
```

The build uses PyInstaller. The source file and icon are included in the repository.

## Configuration and logs

BLZOOM stores `config.json` and `app.log` beside the application executable/script.

## Disclaimer

BLZOOM is an independent utility and is not affiliated with, endorsed by, or sponsored by Riot Games or Valorant. Use at your own risk. Performance depends on the PC, display, capture support, and game settings.

## Credits

Created by **@blazystick**.
