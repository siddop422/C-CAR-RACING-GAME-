# City Police Chase 3D

A C++17 / OpenGL 3.3 open-city police-chase game. This repository contains the full source project and a GitHub Actions workflow for building a 64-bit Windows executable.

## Features

- Procedural 3D city with roads, buildings, sidewalks, parks, streetlamps and traffic lights.
- Player sports car, police cruisers with flashing lightbars, and NPC traffic.
- Vehicle mesh deformation from collisions and gunfire.
- Escalating 1–5 star wanted level with police pursuit AI.
- Four weapons: pistol, tactical SMG, combat shotgun and assault rifle.
- Procedural textures and geometry; no external game-asset downloads are needed.

## Windows download

Open the repository's **Releases** page and download **CityPoliceChase3D-Windows-x64.zip**. Extract it and run `CityPoliceChase3D.exe`.

The first Windows release is built by GitHub Actions from the source in this repository. The executable requires a graphics driver that supports OpenGL 3.3.

## Build from source

Requirements: CMake 3.16+, a C++17 compiler, OpenGL development libraries and an OpenGL 3.3-capable GPU/driver. CMake FetchContent downloads GLFW and GLM on the first configure if they are not already installed.

### Windows (Visual Studio)

```powershell
cmake -S . -B build -A x64
cmake --build build --config Release --parallel 2
.\build\Release\CityPoliceChase3D.exe
```

### Linux / macOS

```sh
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build --parallel 2
./build/CityPoliceChase3D
```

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

## Project layout

- `src/main.cpp` — application entry point and input callbacks
- `src/game.hpp` — game loop, world state, controls, HUD and rendering orchestration
- `src/city.hpp` — procedural city generation
- `src/vehicle.hpp` — vehicle meshes and driving
- `src/weapons.hpp` — weapon models and combat
- `src/mesh.hpp`, `src/shader.hpp`, `src/texture.hpp`, `src/gl_loader.hpp` — rendering support

## Build automation

The workflow in `.github/workflows/windows-release.yml` builds on Windows whenever `main` changes. A commit whose message begins with `[release]` also publishes the Windows ZIP as a GitHub Release. Ordinary commits run CI without replacing the release.

## Notes

This repository was empty before this source project was added. The project name in the repository URL says “CAR RACING”, but the uploaded source is specifically **City Police Chase 3D**.
