# City Police Chase 3D

A native C++17 / OpenGL 3.3 third-person open-city driving game.

## v1.4.0 — steering, patrol AI and Gothic city

- Corrected driving direction: **A = LEFT**, **D = RIGHT**. Forward/reverse steering are checked by automated tests.
- Camera orbit is kept separate from the steering axis.
- Police start in patrol/free-roam mode. Supported crimes add wanted heat; police investigate/pursue only when warranted, use line of sight and cool down after escape.
- Expanded the street grid from 13 x 13 to 15 x 15 blocks and adjusted road/causeway/traffic layouts.
- Added procedural Gothic stone facade texturing and merged low-poly pilasters, buttresses, cornices and pointed roof spires in the old district.
- Improved road/intersection z-fighting and slightly brighter daytime illumination.
- Added automated checks for steering mapping and driving arcs, reverse steering, movement, handbrake and wanted-heat decay.

The Gothic facades are generated procedurally. This update does not download a large external building-asset pack; it retains the existing Kenney CC0 car geometry.

## Downloads

See the [v1.4.0 GitHub Release](https://github.com/siddop422/C-CAR-RACING-GAME-/releases/tag/v1.4.0):

- `CityPoliceChase3D.exe` — Windows x64 executable.
- `CityPoliceChase3D-Windows-x64.zip` — portable package with the executable and notes.
- `CityPoliceChase3D-source.zip` — complete source.
- `CityPoliceChase3D-SHA256SUMS.txt` — SHA-256 checksums for the three main files.

## Controls

| Action | Controls |
|---|---|
| Drive / brake / reverse | W / S |
| Steer left / right | A / D |
| Handbrake | Space while driving |
| Enter / exit vehicle | E |
| Camera orbit | Arrow keys or mouse |
| Walk | WASD while on foot |
| Sprint / jump | Shift / Space while on foot |
| Full map / keyboard help | M / F1 |
| Reset camera / zoom | Home / V |
| Repair vehicle | R |
| Quit / release cursor | Esc |

## Requirements and testing

Requires Windows x64 and a graphics driver supporting OpenGL 3.3. Automated CI builds the Windows Release target and runs `VehiclePhysicsTests`. These tests validate physics and wanted-state functions; they are not an interactive play-test on every target PC.
