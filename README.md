# home-calculators-nim (`v1.0.0`)

Zero-dependency **Nim 2.2** (`home_calculators.nimble`) pure-math library implementing **36 deterministic residential trade geometry, sizing, and material-quantity calculators** (22-language numeric parity across the InstaBids open-source calculator suite) plus **Open Home Quote Standard (OHQS) `v1.16.0`** offline adaptive-field (`complexity_tier`, `permit_relevance`), printable-ASCII (`32..126`), and EN/ES widened `§3.5` physical-safety validators.

- **Zero third-party dependencies** (`std/math`, `std/strutils` only — zero `libpcre` requirement)
- **Zero invented prices** — computes physical dimensions, engineering loads, and material quantities only
- **MIT Licensed** — compiles natively to C/C++/JS for CLI tools, microservices, and AI agent sandboxes

## Quick Start

```bash
nim c -r --hints:off tests/test_home_calculators.nim
```

Or with Nimble:

```bash
nimble test
```

## Example Usage

```nim
import home_calculators

let slab = concreteSlab(20.0, 10.0, 4.0, 10.0)
# slab.areaSqft == 200.0, slab.totalCubicYards == 2.716, slab.bags80lb == 123

let okPack = ohqsIsValidPackId("whole_house_rewire.replacement") # true
let safe = not ohqsHasUnsafeSafetyPrompt("Use inspection report (never open the panel door).") # true
```

## Included Calculators (`36`) & OHQS `v1.16.0` Validators (`8`)

- **Roofing & Exterior (4):** `roofPitch`, `roofSquares`, `sidingMaterials`, `gutterDownspoutSizing`
- **Concrete & Masonry (3):** `concreteSlab`, `sonotubeConcrete`, `asphaltTonnage`
- **Decking, Fencing & Carpentry (6):** `deckBoards`, `railingBalusters`, `fenceMaterials`, `boardFeet`, `stairGeometry`, `wheelchairRampSlope`
- **Interior Finishes (7):** `paintCoverage`, `drywallSheets`, `tileAndMortar`, `backsplashTile`, `hardwoodFlooring`, `carpetArea`, `atticInsulation`
- **HVAC, Plumbing & Electrical (7):** `btuHvacSizing`, `cfmAirflow`, `bathroomExhaustFan`, `dehumidifierSizing`, `waterHeaterSizing`, `electricalPanelLoad`, `solarBatterySizing`
- **Landscaping & Pool (5):** `mulchVolume`, `gravelVolume`, `artificialTurfArea`, `grassSeed`, `poolPumpSizing`
- **Geometry & Volume (4):** `squareFootage`, `cubicYards`, `pipeVolume`, `tankVolumeCylinder`
- **OHQS `v1.16.0` Offline Validators (8):** `ohqsIsPrintableAscii`, `ohqsHasPriceFigure`, `ohqsHasUnsafeSafetyPrompt`, `ohqsIsValidComplexityTier`, `ohqsIsValidPermitRelevance`, `ohqsIsAllowedState`, `ohqsIsValidPackId`, `ohqsIsOfficialOverlayUrl`

## Related Resources

- [Open Home Quote Standard (OHQS) v1.16.0](https://github.com/instabids/open-home-quote-standard)
- [InstaBids Open-Source Ecosystem Hub](https://instabids.github.io/)
- [Interactive Calculators](https://instabids.ai/us/calculators)

*Disclaimer: Calculations provide deterministic engineering and material-quantity estimates for planning only and are not engineering or legal advice. InstaBids does not check, verify, or require contractor licenses or insurance.*
