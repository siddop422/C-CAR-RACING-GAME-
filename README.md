# City Police Chase 3D

This repository contains the C++17 / OpenGL 3.3 game from the submitted source archive.

## Latest gameplay work

- WASD car controls with A/D steering; arrow keys and mouse independently orbit the camera.
- An animated on-foot player, E to enter/exit nearby vehicles, sprinting and jumping.
- A larger Miami-inspired mainland/Biscayne Bay/Miami Beach world, causeways, PortMiami dock island, parks, palms, textured buildings and street assets.
- A working north-up minimap and M full-map overlay with roads, waterways, parks, your position, pedestrians, civilian traffic and police.
- Traffic that follows road loops, stops at modeled traffic signals and keeps a basic following gap.
- Police road-pursuit routing, pedestrian wander/phone/wait/flee states, vehicle physics and damage.

## Latest gameplay work (v1.2.0)

- Fixed the vehicle physics bug that discarded throttle every frame.
- Added cycling daylight, sunset and night lighting.
- Added real car headlamp/taillamp meshes, nearby streetlamp point lights and retained police siren illumination.
- Added an on-screen keyboard guide (F1).

## Downloads

Open [Releases](https://github.com/siddop422/C-CAR-RACING-GAME-/releases/latest):

- **CityPoliceChase3D.exe** — standalone Windows 64-bit executable.
- **CityPoliceChase3D-Windows-x64.zip** — executable and README.
- **CityPoliceChase3D-source.zip** — complete source archive.

Requires an OpenGL 3.3-capable graphics driver.

## Controls

| Action | Key |
| --- | --- |
| Drive | W / S, A / D |
| Walk while on foot | W / A / S / D |
| Handbrake / jump | Space |
| Sprint | Shift |
| Enter / exit vehicle | E |
| Camera orbit | Arrow keys or mouse |
| Zoom / reset camera | V / mouse wheel / Home |
| Full map | M |
| Roof gun | Left mouse; select 1-4 |
| Repair | R |
| Release cursor / quit | Esc |

## Miami map data note

The current in-game geography is a stylized gameplay map, not a surveyed GIS import. It models the mainland, Biscayne Bay, causeways, PortMiami and Miami Beach layout. The public [City of Miami Basemap GIS service](https://gis.miami.gov/gis/rest/services/BaseMaps/City_of_Miami_Basemap/MapServer) is provided as a geographic reference; its listed layers include streets, buildings, parks and neighborhood context. Complete street-centerline and building-footprint geometry is **not** bundled in this build.

## Source and build

The project source is included in `CityPoliceChase3D-source.zip` and stored as a verified archive in the repository. To build on Windows with CMake and Visual Studio 2022:

```powershell
Expand-Archive .\CityPoliceChase3D-source.zip -DestinationPath .\source -Force
cd .\source\city_police_chase_3d
cmake -S . -B build -A x64
cmake --build build --config Release --parallel 2
.\build\Release\CityPoliceChase3D.exe
```

The automated workflow compiles and packages the Windows executable. A commit message beginning with `[release]` publishes a new versioned release.