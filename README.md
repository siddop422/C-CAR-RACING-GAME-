# City Police Chase 3D

A native C++17 / OpenGL 3.3 third-person city driving and on-foot action game.

## v2.1.0 — single-city replacement, Porsche 911 and performance pass

- The supplied Greater Miami / Vice Metro layout is the game's only playable world. Legacy Gothic-era detail geometry and draw calls are removed.
- Starts with 100 pedestrians and 20 active civilian traffic vehicles. Destroyed/expired population members respawn.
- Replaces the player's car with a Porsche 911 Carrera 4S mesh. The companion texture-free GLB is 87,876 bytes (under 100 KB), 1,974 vertices and 2,611 triangles; the game embeds the reduced geometry in C++ and does not need a runtime model loader.
- Removes add-on rear spoiler pieces from the Porsche and rear wings/tail lips from legacy sports/muscle traffic models.
- Revises vehicle handling with speed-dependent bicycle steering, wheelbase-based yaw, grip-limited lateral slip, drag, braking and handbrake drift.
- Blocks firing and weapon selection while inside a vehicle.
- Adds camera-frustum culling, front-to-back CPU screen-space building occlusion and 96-metre chunks for repeated façade/street geometry.

**Performance note:** occlusion is a CPU screen-space approximation, not hardware-query occlusion. Actual FPS depends on scene and hardware; no FPS guarantee is made. Manual play-testing on the target PC is still required.

## v2.0.0 — Greater Miami / Vice Metro and on-foot combat

- Replaced the prior gothic/old-town visual theme with a Miami-inspired world layout based on the supplied Greater Miami / Vice Metro 3D reference. The native game creates the world from C++ geometry; it does not load the HTML, Three.js, CDN scripts or a flat screenshot as its map.
- Reworked the mainland districts into Wynwood mural/warehouse blocks, Design District low-rise commercial buildings, pastel Little Havana / Calle Ocho storefronts, Coconut Grove-style low-rise blocks, Downtown/Brickell/Edgewater towers, PortMiami freight blocks and Miami Beach Art Deco buildings.
- Added a five-island visual chain in Biscayne Bay, PortMiami dock/container landmark, Miami Beach Lummus Park, a boardwalk/promenade, sand edge, lifeguard towers and a South Pointe-style pier. The island meshes are scenery rather than independently driveable land.
- Opened four causeway rows in the actual road mesh and map: Julia Tuttle / I-195, Venetian, MacArthur / I-395 and Rickenbacker. Police cross-shore routes and a subset of civilian commuter loops now stay on adjacent grid road nodes and use those causeways rather than cutting directly through the bay.
- Updated the in-game map to draw the replacement coast, beach strips, islands, PortMiami, district labels and all four causeways from the same world coordinates as the 3D scene.
- Improved on-foot combat: **RMB** enters a closer over-the-shoulder aim view, the projectile ray is calculated from the rendered camera centre, and the weapon follows the aiming direction. Four existing weapon slots now use finite magazines and reserve ammunition; **R** reloads while on foot, each weapon has its own reload duration, and firing is blocked during reload. The weapon tilts through a procedural reload motion and the HUD shows magazine/reserve counts and reload status.
- Bullet collision now sweeps the full travelled segment against building AABBs. Pedestrians have health and flee after hits; the deployed foot officer can also take damage. These are game-state hits, not just muzzle-flash or screen effects.
- Kept the existing Apex V10 GT driving model, car damage, traffic/police vehicles, shops, pursuit logic and on-foot movement. Repeated scenery is merged into static meshes to limit extra draw calls.

**Geography note:** this is a gameplay-scale Miami-inspired reconstruction of the supplied reference, not a survey-accurate GIS reproduction. Bay islands are visual landmarks, not boat-accessible or individually walkable terrain. The main road network remains a compact grid approximation so existing vehicle, pedestrian and pursuit systems can use it.

## v1.8.1 — crossing generation and sidewalk placement fix

- Fixed zebra-crossing generation to use the same deterministic intersection grid as traffic lights. Crossings are now built before the signal list is populated, so they are present in the rendered city.
- Moved café terraces and bus shelters out of building footprints and onto open sidewalk edges.

## v1.8.0 — Miami world detail and street life

- Added merged architectural detailing across the city: façade mullions, floor bands, rooftop parapets and crowns, stronger Downtown/Brickell tower silhouettes, pastel stepped Art Deco treatments on Miami Beach, and abstract mural panels in Wynwood.
- Added lived-in street and park dressing: benches, planters, shrubs, café tables and umbrellas, bus shelters, sidewalk bins, hydrants and zebra crossings at signalized junctions.
- Fuller nine-frond palms and refreshed district/landmark labels on the full city map, including Wynwood, Brickell, Little Havana, Art Deco, Bayfront Park, I-95 and I-395 / Arsht.
- Raised ambient population to 14 civilian traffic vehicles and 48 pedestrians, with more clothing variation. Repeated world detail is merged into static meshes to keep draw-call overhead low.
- The map is a gameplay-scale Miami-inspired approximation, guided by Miami DDA district, waterfront and transportation references rather than surveyed GIS coordinates.

## v1.7.0 — crash integrity, smarter pedestrians and advanced police

- Corrected vehicle damage placement on wall, vehicle and prop impacts. Only the contact-facing body panels deform, with a hard inward depth limit to prevent mesh separation.
- Vehicle and building collision footprints now match the oriented car body dimensions, and the Apex V10 GT is 12% larger with its wheels and details attached to the same scaled chassis.
- Confirmed standard controls: W forward, S reverse, A left, D right. Camera arrows remain independent.
- Police pursuit units accelerate faster at higher wanted levels; civilian traffic yields to nearby active-siren cruisers.
- Added an on-foot police approach and surrender sequence with a three-second compliance countdown, visible cuffing animation and a $250 fine.
- Pedestrians predict vehicle paths and react to traffic, gunfire and police sirens, with obstacle avoidance and crowd separation.
- Distance culling reduces rendering work for roads, sidewalks, parks, bridge rails, street lamps and distant vehicles without removing simulation entities.

## v1.6.0 — Apex V10 GT player car and corrected controls

- Replaced the player vehicle with the supplied **Apex V10 GT** from the user-provided Three.js showroom source. This is a native C++ mesh port of its sculpted body silhouette, wheel-arch side pods, cabin glass, pillars, doors, carbon aero, rear wing, mid-engine bay, exhausts, mirrors, LED light clusters, rear light bar and cockpit interior.
- The player Apex uses its own low-profile 5-spoke alloy wheels, tires, tread, rotors and calipers, aligned to the model's original four wheel positions.
- Apex geometry is merged into one dynamic body mesh for real-time vertex deformation; collisions and bullets can dent the body. Its four wheel suspension springs, body pitch/roll, steering and wheel spin remain attached to the new model.
- Added Apex-specific handling: higher acceleration/top speed, sharper tyre grip, a firmer four-corner suspension and controllable handbrake response.
- Confirmed controls: **W = forward, S = reverse, A = left, D = right**. Arrow keys control only the camera: Left/Right orbit left/right, Up/Down raise/lower the view. Camera orbit never changes vehicle input.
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
| Drive forward / reverse | W / S |
| Steer left / right | A / D |
| Handbrake | Space while driving |
| Enter / exit vehicle | E |
| Walk / run | WASD / Shift while on foot |
| Jump | Space while on foot |
| Aim / shoot | Mouse aim / Left mouse button; Right mouse shoulder aim on foot |
| Select weapon | 1–4 (locked during reload) |
| Interact with nearby shop | F |
| Full city map | M |
| Camera orbit | Left / Right arrows orbit left / right; Up / Down raise / lower camera; mouse drag also orbits |
| Reset camera / zoom | Home / V |
| Reload on foot / repair vehicle | R |
| Keyboard help / quit | F1 / Esc |

## Shop locations

- Calle Ocho Arms — Little Havana, ammo and weapon supplies.
- Havana Market — Little Havana, on-foot health service.
- Grove Motor Works — Coconut Grove-style district, vehicle repair.
- City Guns — downtown, ammo and weapon supplies.
- Downtown Auto — downtown, vehicle repair.
- Dockside Market — port district, on-foot health service.
- Beach Supplies — Miami Beach, on-foot health service.
- Coastal Garage — Miami Beach, vehicle repair.

## Requirements and testing

Requires Windows x64 and a graphics driver supporting OpenGL 3.3. Low-end graphics remain a priority: shared meshes, compact procedural geometry, distance culling and a small dynamic light budget are retained.

The Windows CI workflow compiles the Release build and runs `VehiclePhysicsTests`. Automated tests cover W/S forward/reverse, A/D steering, camera-arrow directions, Apex mesh bounds and topology, Apex forward/left/right/reverse handling, front-face-only collision deformation and dent-depth limits, scaled contact extents, graduated police pursuit physics, suspension stability, wanted-state decay, magazine/reserve reload transfer, reload fire-lock, swept wall-hit geometry, four-causeway routing and cross-shore civilian/police road-node checks, plus shop refill behaviour. CI compilation and unit tests do not replace an interactive visual/gameplay play-test on your PC; the new 3D scene and combat still need hands-on validation on Windows hardware.
