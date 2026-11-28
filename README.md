# City Police Chase 3D

A native C++17 / OpenGL 3.3 third-person open-city driving and police-chase game.

## v1.3.0 — vehicle reliability and imported car models

- Reworked the longitudinal and lateral vehicle simulation so player, civilian and police cars accelerate, brake, reverse, steer and drift through the same physics update.
- Fixed closed traffic routes so cars correctly wrap to the first waypoint instead of parking permanently at the last one.
- Police spawn on a clear road lane near the player, follow a road route and retry when the pursuit vehicle becomes blocked.
- Improved recovery from building penetration and vehicle overlap.
- Starts at midday with a slower day/night cycle and brighter daytime ambient/direct lighting.
- Embeds Kenney CC0 sedan, police sedan and SUV mesh geometry as compact quantized C++ arrays, so the models need no runtime asset downloads.
- Added CTest checks for player acceleration, reverse, steering, police acceleration, civilian acceleration and handbrake braking.
- Uses release compiler/linker optimization and compressed Windows/source ZIPs.

**Model note:** the imported Kenney geometry retains its vertex positions, normals and UV coordinates. This build applies the game's existing colour/tint material path; original Kenney image textures are not bundled. Wheels, lamp lenses, police lightbars and some car details remain game-generated meshes.

## Downloads

See the [v1.3.0 GitHub Release](https://github.com/siddop422/C-CAR-RACING-GAME-/releases/tag/v1.3.0):

- `CityPoliceChase3D.exe` — standalone Windows x64 executable.
- `CityPoliceChase3D-Windows-x64.zip` — executable and README/provenance notes.
- `CityPoliceChase3D-source.zip` — full C++ source, including the embedded imported vehicle models.

Requires a graphics driver supporting OpenGL 3.3.

## Controls

| Action | Controls |
|---|---|
| Drive / brake / reverse | W / S |
| Steer | A / D |
| Camera orbit | Arrow keys or mouse |
| Enter / exit nearest vehicle | E |
| Walk | WASD while on foot |
| Sprint / jump | Shift / Space while on foot |
| Handbrake | Space while driving |
| Full map / keyboard help | M / F1 |
| Reset camera / camera mode | Home / V |
| Repair vehicle | R |
| Quit / release cursor | Esc |

## Model provenance

The embedded car body meshes are derived from Kenney Car Kit 3.1, released under CC0 1.0 Universal. See [ASSET_PROVENANCE.md](ASSET_PROVENANCE.md) and [Kenney's Car Kit](https://kenney.nl/assets/car-kit).

## Build from source

Requirements: CMake 3.16+, Visual Studio 2022 C++ tools, OpenGL 3.3-capable GPU/driver and internet access on first configure if GLFW/GLM are not installed locally.

```powershell
cmake -S . -B build -A x64 -DBUILD_TESTING=ON
cmake --build build --config Release --parallel 2
ctest --test-dir build -C Release --output-on-failure
.\build\Release\CityPoliceChase3D.exe
```

The Windows GitHub Actions workflow builds the executable and runs the vehicle physics tests before publishing a versioned release. A passing CI test verifies the physics update code; it is not a substitute for interactive play-testing on every PC.
