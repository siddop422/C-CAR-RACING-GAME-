# City Police Chase 3D

A native C++17 / OpenGL 3.3 third-person city driving and on-foot action game.

## v1.5.0 — HUD, on-foot combat, shops and vehicle detail

- Added an always-visible in-game HUD for driving/on-foot mode, vehicle model, credits, health, speed, wanted level, weapon selection and ammo.
- The same mouse-left-button firing system now works while driving and while on foot. The on-foot character raises and holds the selected weapon; the camera reticle indicates aim direction.
- Weapons have finite magazines/reserves. Four weapon slots are shown on the HUD, and the selected weapon's remaining rounds are displayed.
- Pedestrian hit detection uses the bullet's swept travel segment to avoid fast projectiles tunnelling through targets.
- Added eight car body styles: sedan, police sedan, SUV, sports coupe, estate/wagon, pickup, taxi and muscle car. Imported CC0 vehicle meshes are used as the base, with distinct bodywork such as spoilers, roof rails, pickup beds, taxi sign and hood scoop.
- Upgraded the shared wheel model with deeper tires, tread blocks, five-spoke alloy faces and lug nuts.
- Added four independently animated suspension springs. Acceleration, braking, cornering, uneven road response and collision impulses compress/rebound individual wheels and move the chassis. Existing deformable body panels now accumulate stable impact dents and trigger suspension rebound.
- Added eight discoverable storefronts with 3D awnings, fascias and doors. Shops are marked on the minimap and labelled on the full city map.
- **M** opens/closes the full map. Red markers are weapon shops, gold markers are garages and green markers are markets. Walk or drive near a shop and press **F** to interact.
- Weapon shops refill all weapon ammo for 150 credits; garages repair the current car for 250 credits; markets restore on-foot health for 100 credits. Credits start at 1,200 and are earned by disabling vehicles.

## Controls

| Action | Controls |
|---|---|
| Drive / brake / reverse | W / S |
| Steer left / right | A / D |
| Handbrake | Space while driving |
| Enter / exit vehicle | E |
| Walk / run | WASD / Shift while on foot |
| Jump | Space while on foot |
| Aim / shoot | Mouse aim / Left mouse button (driving and on foot) |
| Select weapon | 1–4 |
| Interact with nearby shop | F |
| Full city map | M |
| Camera orbit | Arrow keys or mouse |
| Reset camera / zoom | Home / V |
| Repair vehicle | R |
| Keyboard help / quit | F1 / Esc |

## Shop locations

- Gothic Arms — old Gothic district, ammo and weapon supplies.
- Old Town Market — old town, on-foot health service.
- Iron Cross Garage — old town, vehicle repair.
- City Guns — downtown, ammo and weapon supplies.
- Downtown Auto — downtown, vehicle repair.
- Dockside Market — port district, on-foot health service.
- Beach Supplies — Miami Beach, on-foot health service.
- Coastal Garage — Miami Beach, vehicle repair.

## Requirements and testing

Requires Windows x64 and a graphics driver supporting OpenGL 3.3. Low-end graphics remain a priority: shared meshes, compact procedural geometry, distance culling and a small dynamic light budget are retained.

The Windows CI workflow compiles the Release build and runs `VehiclePhysicsTests`. Automated tests cover A/D steering, forward/reverse movement, suspension stability, wanted-state decay, ammo consumption and shop refill behaviour. These checks do not replace an interactive play-test on your PC.
