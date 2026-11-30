# Third-party and user-supplied model provenance

## Apex V10 GT player car

- Source: the complete Apex V10 GT interactive Three.js showroom HTML supplied by the user in the conversation.
- Conversion: ported into native C++ / OpenGL mesh generation in `src/apex_v10_model.hpp`; body, wheel arches, glass, cabin, aero, engine bay, doors, lighting details, five-spoke wheels, tread and brake hardware are generated as game-native vertex/index meshes.
- No Three.js, CDN, browser, external model downloader or runtime internet dependency is required by the game.
- The source HTML defines the design procedurally rather than attaching a standalone GLB/FBX file. The C++ port retains the authored overall dimensions, principal profile curves and major component positions; a few transparent/PBR and accessory details are approximated for the game's single-pass vertex-colour renderer.

## Traffic and police vehicles

- Pack: Kenney Car Kit 3.1
- Creator: Kenney — https://kenney.nl
- Source page: https://kenney.nl/assets/car-kit
- License: Creative Commons Zero 1.0 Universal (CC0)
- Imported groups: sedan body; police sedan body and grille; SUV body.
- Conversion: OBJ face groups are triangulated, unique position/normal/UV tuples are indexed, and values are quantized to signed 16-bit integers at 1e-4 precision. The arrays live in `src/kenney_vehicle_models.hpp`.
- No original image textures are redistributed; traffic colours use the game's vertex-colour/tint pipeline. Wheels and lamps are game-generated meshes.

Kenney's CC0 license allows reuse without attribution. Kenney is credited here as a courtesy.


## Miami world detail (v1.8.0)

- Source references: Miami Downtown Development Authority (DDA) Maps and Transportation & Mobility pages, including Downtown/Brickell districts, Biscayne Bay, PortMiami, I-95/I-395 approaches, causeways, waterfront parks and cultural corridor: https://www.miamidda.com/Business-Development/Data-Research/Maps and https://www.miamidda.com/Urban-Planning/Transportation-Mobility
- Additional city mapping reference: City of Miami GIS portal for streets, parks and neighborhood context: https://gis.miami.gov/gisapps/
- Conversion: all new façades, Art Deco bands/fins, abstract mural panels, benches, planters, café furniture, bus shelters, bins, hydrants and crosswalks are procedural C++ meshes created for this game. No external model, map-tile, image or runtime download dependency was added.
- Geography: the playable grid remains a stylized approximation using documented district ordering and waterfront/causeway relationships, not survey-grade street coordinates.
