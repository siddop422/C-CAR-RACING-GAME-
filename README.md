# City Police Chase 3D

A C++17 / OpenGL 3.3 open-city police-chase game. This is the project contained in the uploaded ZIP.

## Features

- Procedural 3D city with roads, buildings, sidewalks, parks, streetlamps and traffic lights.
- Player sports car, police cruisers with flashing lightbars, and NPC traffic.
- Vehicle mesh deformation from collisions and gunfire.
- Escalating 1–5 star wanted level with police pursuit AI.
- Four weapons: pistol, tactical SMG, combat shotgun and assault rifle.
- Procedural textures and geometry; no external game-asset downloads are needed.

## Downloads

Open the [Releases page](https://github.com/siddop422/C-CAR-RACING-GAME-/releases/latest) for:

- **CityPoliceChase3D.exe** — standalone Windows 64-bit executable.
- **CityPoliceChase3D-Windows-x64.zip** — executable bundled with README.
- **CityPoliceChase3D-source.zip** — complete C++ source project.

Extract the Windows ZIP and run `CityPoliceChase3D.exe`, or download the standalone executable. The game requires a graphics driver that supports OpenGL 3.3.

## Source in this repository

The complete source project is also stored directly in this repository as `CityPoliceChase3D-source.zip`. Download that file from the repository's Code view, or use the matching source ZIP from Releases.

The `source-archive-parts/` folder and `tools/rebuild-source-archive.ps1` provide a second, integrity-checked copy used by the automated Windows build. Reconstruct it with:

```powershell
powershell -ExecutionPolicy Bypass -File .\tools\rebuild-source-archive.ps1
```

The script verifies the expected SHA-256 before writing `CityPoliceChase3D-source.zip`.

## Build from source

Extract the source ZIP, then build from the project folder:

```powershell
Expand-Archive .\CityPoliceChase3D-source.zip -DestinationPath .\source -Force
cd .\source\city_police_chase_3d
cmake -S . -B build -A x64
cmake --build build --config Release --parallel 2
.\build\Release\CityPoliceChase3D.exe
```

Requirements: CMake 3.16+, Visual Studio 2022 C++ tools, OpenGL 3.3-capable GPU/driver and an internet connection on first configure (CMake FetchContent downloads GLFW and GLM when needed).

## Controls

| Action | Controls |
| --- | --- |
| Accelerate / brake and reverse | W / S or Up / Down |
| Steer | A / D or Left / Right |
| Handbrake / drift | Space |
| Aim / camera look | Mouse movement |
| Fire | Left mouse button |
| Change weapon | 1 / 2 / 3 / 4 or mouse wheel |
| Reset / repair car | R |
| Release / capture mouse; quit | Esc |

Click the game window to capture the mouse for aiming. Press Esc to release it; press Esc again to quit.

## Automated Windows build

`.github/workflows/windows-release.yml` reconstructs and verifies the source ZIP, compiles the x64 Windows executable, and publishes the executable and ZIP downloads when a commit message begins with `[release]`.

## Project identity

The uploaded project is **City Police Chase 3D**, a police-chase game. The repository URL contains “CAR-RACING”, but the uploaded source is not a car-racing project.
