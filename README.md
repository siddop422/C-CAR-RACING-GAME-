# City Police Chase 3D

A C++17 / OpenGL 3.3 open-city police-chase game. The full source project is included in this repository as **CityPoliceChase3D-source.zip**.

## Features

- Procedural 3D city with roads, buildings, sidewalks, parks, streetlamps and traffic lights.
- Player sports car, police cruisers with flashing lightbars, and NPC traffic.
- Vehicle mesh deformation from collisions and gunfire.
- Escalating 1–5 star wanted level with police pursuit AI.
- Four weapons: pistol, tactical SMG, combat shotgun and assault rifle.
- Procedural textures and geometry; no external game-asset downloads are needed.

## Windows download

Open the repository's **Releases** page and download **CityPoliceChase3D-Windows-x64.zip**. Extract it and run `CityPoliceChase3D.exe`.

The Windows build is compiled on a GitHub-hosted Windows runner from the source archive committed here. The executable requires a graphics driver that supports OpenGL 3.3.

## Build from source

Download and extract `CityPoliceChase3D-source.zip`. In PowerShell, from the extracted folder:

```powershell
cd city_police_chase_3d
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

## Build automation

`.github/workflows/windows-release.yml` compiles the x64 Windows executable. A `[release]` commit also publishes the ZIP on the GitHub Releases page; ordinary commits run the build without replacing the release.

## Note

The uploaded project is **City Police Chase 3D**, a police-chase game. The repository URL contains “CAR-RACING”, but the ZIP does not contain a car-racing project.
