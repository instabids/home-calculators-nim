## InstaBids Home Project Calculators — Pure Nim 2.2 Library
## Version: 1.0.0 (OHQS v1.16.0 · 22-language numeric parity)
## Zero third-party dependencies (std/math & std/strutils only). Zero invented prices.
## MIT License — Copyright (c) 2026 InstaBids Labs, Inc. (https://instabids.ai)

import std/[math, strutils]

const
  PackageVersion* = "1.0.0"
  OhqsVersion* = "1.16.0"
  CalculatorCount* = 36

  PiVal = 3.14159265358979323846
  GalPerCuft = 7.480519
  LitersPerGal = 3.785412
  SqftPerAcre = 43560.0
  SqftPerSqm = 10.76391
  CuftPerCuyd = 27.0
  CuftPerCum = 35.314667

type
  CalculatorInfo* = object
    slug*: string
    fnName*: string
    category*: string
    webUrl*: string

  RoofPitchResult* = object
    ok*: bool
    risePer12*: float
    angleDegrees*: float
    slopePercent*: float
    pitchMultiplier*: float

  RoofSquaresResult* = object
    ok*: bool
    pitchMultiplier*: float
    slopedSqft*: float
    totalSqftWithWaste*: float
    roofingSquares*: float
    shingleBundles*: int
    underlaymentRolls*: int

  SidingMaterialsResult* = object
    ok*: bool
    netSqft*: float
    totalSqftWithWaste*: float
    sidingSquares*: float
    panelsNeeded*: int

  GutterDownspoutResult* = object
    ok*: bool
    roofDrainageSqft*: float
    peakRunoffGpm*: float
    recommendedDownspouts*: int

  ConcreteSlabResult* = object
    ok*: bool
    areaSqft*: float
    baseCubicFeet*: float
    totalCubicFeet*: float
    totalCubicYards*: float
    bags60lb*: int
    bags80lb*: int

  SonotubeConcreteResult* = object
    ok*: bool
    tubeCount*: int
    cubicFeetPerTube*: float
    totalCubicFeet*: float
    totalCubicYards*: float
    bags80lb*: int

  AsphaltTonnageResult* = object
    ok*: bool
    areaSqft*: float
    cubicYards*: float
    estimatedTons*: float

  DeckBoardsResult* = object
    ok*: bool
    deckAreaSqft*: float
    boardRows*: int
    totalLinearFeet*: float
    boardsNeeded*: int

  RailingBalustersResult* = object
    ok*: bool
    balustersNeeded*: int
    actualClearSpacingIn*: float
    onCenterSpacingIn*: float

  FenceMaterialsResult* = object
    ok*: bool
    sections*: int
    postsNeeded*: int
    railsNeeded*: int
    picketsNeeded*: int
    concreteBagsNeeded*: int

  BoardFeetResult* = object
    ok*: bool
    boardFeetPerPiece*: float
    totalBoardFeet*: float
    quantity*: int

  StairGeometryResult* = object
    ok*: bool
    riserCount*: int
    actualRiserIn*: float
    treadCount*: int
    treadDepthIn*: float
    totalRunIn*: float
    stringerLengthIn*: float

  WheelchairRampResult* = object
    ok*: bool
    runInches*: float
    runFeet*: float
    angleDegrees*: float
    intermediateLandings*: int

  PaintCoverageResult* = object
    ok*: bool
    netAreaSqft*: float
    totalCoatAreaSqft*: float
    exactGallons*: float
    gallonsToBuy*: int
    quartsEquivalent*: int

  DrywallSheetsResult* = object
    ok*: bool
    totalAreaSqft*: float
    sheetAreaSqft*: float
    sheetsNeeded*: int
    jointTapeFeet*: int
    screwsEstimated*: int

  TileAndMortarResult* = object
    ok*: bool
    totalAreaSqft*: float
    tilesNeeded*: int
    thinset50lbBags*: int
    grout10lbBags*: int

  BacksplashTileResult* = object
    ok*: bool
    netAreaSqft*: float
    totalAreaSqft*: float
    tilesNeeded*: int

  HardwoodFlooringResult* = object
    ok*: bool
    netAreaSqft*: float
    totalAreaSqft*: float
    boxesNeeded*: int

  CarpetAreaResult* = object
    ok*: bool
    totalSqft*: float
    totalSqyd*: float
    linearFeetOfRoll*: float

  AtticInsulationResult* = object
    ok*: bool
    addedRValue*: float
    addedDepthIn*: float
    bagsNeeded*: int

  BtuHvacResult* = object
    ok*: bool
    estimatedBtuPerHr*: int
    estimatedTons*: float
    nominalHalfTonStep*: float

  CfmAirflowResult* = object
    ok*: bool
    roomVolumeCuft*: float
    requiredCfm*: float

  BathroomExhaustFanResult* = object
    ok*: bool
    cfmByArea*: float
    cfmBy8Ach*: float
    recommendedMinCfm*: int

  DehumidifierResult* = object
    ok*: bool
    areaSqft*: float
    recommendedPintsPerDay*: int

  WaterHeaterResult* = object
    ok*: bool
    occupants*: int
    peakDemandGpm*: float
    recommendedTankFhrGallons*: int

  ElectricalPanelLoadResult* = object
    ok*: bool
    generalConnectedVa*: int
    generalDemandVa*: int
    totalDemandVa*: int
    estimatedAmps*: float

  SolarBatteryResult* = object
    ok*: bool
    usableKwhRequired*: float
    nominalBatteryKwh*: float

  MulchVolumeResult* = object
    ok*: bool
    cubicFeet*: float
    cubicYards*: float
    bagsNeeded*: int

  GravelVolumeResult* = object
    ok*: bool
    areaSqft*: float
    cubicYards*: float
    estimatedTons*: float

  ArtificialTurfResult* = object
    ok*: bool
    netAreaSqft*: float
    totalAreaSqft*: float
    rollLinearFeet*: float
    infillPounds*: float

  GrassSeedResult* = object
    ok*: bool
    areaSqft*: float
    seedPounds*: float

  PoolPumpResult* = object
    ok*: bool
    poolGallons*: float
    turnoverHours*: float
    requiredGpm*: float

  SquareFootageResult* = object
    ok*: bool
    squareFeet*: float
    squareYards*: float
    squareMeters*: float
    acres*: float

  CubicYardsResult* = object
    ok*: bool
    cubicFeet*: float
    cubicYards*: float
    cubicMeters*: float

  PipeVolumeResult* = object
    ok*: bool
    cubicFeet*: float
    usGallons*: float
    liters*: float

  TankVolumeResult* = object
    ok*: bool
    cubicFeet*: float
    usGallons*: float
    liters*: float

proc roundTo(v: float, digits: int): float =
  let scale = pow(10.0, float(digits))
  let scaled = v * scale
  let nudged = if scaled >= 0.0: scaled + 1.0e-12 else: scaled - 1.0e-12
  result = math.round(nudged) / scale
  if abs(result) < 1.0e-15:
    result = 0.0

proc ceilClean(v: float): int =
  int(math.ceil(roundTo(v, 9)))

proc listCalculators*(): seq[CalculatorInfo] =
  @[
    CalculatorInfo(slug: "roof-pitch", fnName: "roofPitch", category: "roofing-exterior", webUrl: "https://instabids.ai/us/calculators/roof-pitch"),
    CalculatorInfo(slug: "roof-squares", fnName: "roofSquares", category: "roofing-exterior", webUrl: "https://instabids.ai/us/calculators/roof-squares"),
    CalculatorInfo(slug: "siding-materials", fnName: "sidingMaterials", category: "roofing-exterior", webUrl: "https://instabids.ai/us/calculators/siding-materials"),
    CalculatorInfo(slug: "gutter-downspout-sizing", fnName: "gutterDownspoutSizing", category: "roofing-exterior", webUrl: "https://instabids.ai/us/calculators/gutter-guards"),
    CalculatorInfo(slug: "concrete", fnName: "concreteSlab", category: "concrete-masonry", webUrl: "https://instabids.ai/us/calculators/concrete"),
    CalculatorInfo(slug: "sonotube-concrete", fnName: "sonotubeConcrete", category: "concrete-masonry", webUrl: "https://instabids.ai/us/calculators/sonotube-concrete"),
    CalculatorInfo(slug: "asphalt", fnName: "asphaltTonnage", category: "concrete-masonry", webUrl: "https://instabids.ai/us/calculators/asphalt"),
    CalculatorInfo(slug: "deck-boards", fnName: "deckBoards", category: "decking-fencing-carpentry", webUrl: "https://instabids.ai/us/calculators/deck-boards"),
    CalculatorInfo(slug: "railing-baluster", fnName: "railingBalusters", category: "decking-fencing-carpentry", webUrl: "https://instabids.ai/us/calculators/railing-baluster"),
    CalculatorInfo(slug: "fence-materials", fnName: "fenceMaterials", category: "decking-fencing-carpentry", webUrl: "https://instabids.ai/us/calculators/fence-materials"),
    CalculatorInfo(slug: "board-foot", fnName: "boardFeet", category: "decking-fencing-carpentry", webUrl: "https://instabids.ai/us/calculators/board-foot"),
    CalculatorInfo(slug: "stair-geometry", fnName: "stairGeometry", category: "decking-fencing-carpentry", webUrl: "https://instabids.ai/us/calculators"),
    CalculatorInfo(slug: "wheelchair-ramp-slope", fnName: "wheelchairRampSlope", category: "decking-fencing-carpentry", webUrl: "https://instabids.ai/us/calculators/wheelchair-ramp-slope"),
    CalculatorInfo(slug: "paint", fnName: "paintCoverage", category: "interior-finishes", webUrl: "https://instabids.ai/us/calculators/paint"),
    CalculatorInfo(slug: "drywall", fnName: "drywallSheets", category: "interior-finishes", webUrl: "https://instabids.ai/us/calculators/drywall"),
    CalculatorInfo(slug: "tile-grout-mortar", fnName: "tileAndMortar", category: "interior-finishes", webUrl: "https://instabids.ai/us/calculators/tile-grout-mortar"),
    CalculatorInfo(slug: "backsplash-tile", fnName: "backsplashTile", category: "interior-finishes", webUrl: "https://instabids.ai/us/calculators/backsplash-tile"),
    CalculatorInfo(slug: "hardwood-flooring", fnName: "hardwoodFlooring", category: "interior-finishes", webUrl: "https://instabids.ai/us/calculators/hardwood-flooring"),
    CalculatorInfo(slug: "carpet", fnName: "carpetArea", category: "interior-finishes", webUrl: "https://instabids.ai/us/calculators/carpet"),
    CalculatorInfo(slug: "attic-insulation-sizing", fnName: "atticInsulation", category: "interior-finishes", webUrl: "https://instabids.ai/us/calculators/attic-insulation-sizing"),
    CalculatorInfo(slug: "btu-hvac-sizing", fnName: "btuHvacSizing", category: "hvac-plumbing-electrical", webUrl: "https://instabids.ai/us/calculators/btu-hvac-sizing"),
    CalculatorInfo(slug: "cfm-airflow", fnName: "cfmAirflow", category: "hvac-plumbing-electrical", webUrl: "https://instabids.ai/us/calculators/cfm-airflow"),
    CalculatorInfo(slug: "bathroom-exhaust-fan", fnName: "bathroomExhaustFan", category: "hvac-plumbing-electrical", webUrl: "https://instabids.ai/us/calculators/bathroom-exhaust-fan"),
    CalculatorInfo(slug: "dehumidifier-sizing", fnName: "dehumidifierSizing", category: "hvac-plumbing-electrical", webUrl: "https://instabids.ai/us/calculators/dehumidifier-sizing"),
    CalculatorInfo(slug: "water-heater-sizing", fnName: "waterHeaterSizing", category: "hvac-plumbing-electrical", webUrl: "https://instabids.ai/us/calculators/water-heater-sizing"),
    CalculatorInfo(slug: "electrical-panel-load", fnName: "electricalPanelLoad", category: "hvac-plumbing-electrical", webUrl: "https://instabids.ai/us/calculators/electrical-panel-load"),
    CalculatorInfo(slug: "solar-battery-sizing", fnName: "solarBatterySizing", category: "hvac-plumbing-electrical", webUrl: "https://instabids.ai/us/calculators/solar-battery-sizing"),
    CalculatorInfo(slug: "mulch", fnName: "mulchVolume", category: "landscaping-pool", webUrl: "https://instabids.ai/us/calculators/mulch"),
    CalculatorInfo(slug: "gravel", fnName: "gravelVolume", category: "landscaping-pool", webUrl: "https://instabids.ai/us/calculators/gravel"),
    CalculatorInfo(slug: "artificial-turf", fnName: "artificialTurfArea", category: "landscaping-pool", webUrl: "https://instabids.ai/us/calculators/artificial-turf"),
    CalculatorInfo(slug: "grass-seed", fnName: "grassSeed", category: "landscaping-pool", webUrl: "https://instabids.ai/us/calculators/grass-seed"),
    CalculatorInfo(slug: "pool-pump-sizing", fnName: "poolPumpSizing", category: "landscaping-pool", webUrl: "https://instabids.ai/us/calculators/pool-pump-sizing"),
    CalculatorInfo(slug: "square-footage", fnName: "squareFootage", category: "geometry-volume", webUrl: "https://instabids.ai/us/calculators/square-footage"),
    CalculatorInfo(slug: "cubic-yard", fnName: "cubicYards", category: "geometry-volume", webUrl: "https://instabids.ai/us/calculators/cubic-yard"),
    CalculatorInfo(slug: "pipe-volume", fnName: "pipeVolume", category: "geometry-volume", webUrl: "https://instabids.ai/us/calculators/pipe-volume"),
    CalculatorInfo(slug: "tank-volume", fnName: "tankVolumeCylinder", category: "geometry-volume", webUrl: "https://instabids.ai/us/calculators/tank-volume")
  ]

proc roofPitch*(riseIn, runIn: float): RoofPitchResult =
  if riseIn < 0.0 or runIn <= 0.0: return
  RoofPitchResult(
    ok: true,
    risePer12: roundTo((riseIn / runIn) * 12.0, 2),
    angleDegrees: roundTo(arctan2(riseIn, runIn) * (180.0 / PiVal), 2),
    slopePercent: roundTo((riseIn / runIn) * 100.0, 2),
    pitchMultiplier: roundTo(hypot(riseIn, runIn) / runIn, 4)
  )

proc roofSquares*(footprintSqft, pitchRisePer12, wastePct: float, bundlesPerSq: int, underlayRoll: float): RoofSquaresResult =
  if footprintSqft <= 0.0 or pitchRisePer12 < 0.0 or wastePct < 0.0 or bundlesPerSq <= 0 or underlayRoll <= 0.0: return
  let mult = hypot(pitchRisePer12, 12.0) / 12.0
  let sloped = footprintSqft * mult
  let total = sloped * (1.0 + wastePct / 100.0)
  let sq = total / 100.0
  RoofSquaresResult(
    ok: true,
    pitchMultiplier: roundTo(mult, 4),
    slopedSqft: roundTo(sloped, 2),
    totalSqftWithWaste: roundTo(total, 2),
    roofingSquares: roundTo(sq, 2),
    shingleBundles: ceilClean(sq * float(bundlesPerSq)),
    underlaymentRolls: ceilClean(total / underlayRoll)
  )

proc sidingMaterials*(wallSqft, openingsSqft, wastePct, panelSqft: float): SidingMaterialsResult =
  if wallSqft <= 0.0 or openingsSqft < 0.0 or openingsSqft >= wallSqft or wastePct < 0.0 or panelSqft <= 0.0: return
  let net = wallSqft - openingsSqft
  let total = net * (1.0 + wastePct / 100.0)
  SidingMaterialsResult(
    ok: true,
    netSqft: roundTo(net, 2),
    totalSqftWithWaste: roundTo(total, 2),
    sidingSquares: roundTo(total / 100.0, 2),
    panelsNeeded: ceilClean(total / panelSqft)
  )

proc gutterDownspoutSizing*(drainageSqft, rainfallInHr, capSqft: float): GutterDownspoutResult =
  if drainageSqft <= 0.0 or rainfallInHr <= 0.0 or capSqft <= 0.0: return
  GutterDownspoutResult(
    ok: true,
    roofDrainageSqft: roundTo(drainageSqft, 2),
    peakRunoffGpm: roundTo(drainageSqft * rainfallInHr * 0.01039, 2),
    recommendedDownspouts: max(1, ceilClean(drainageSqft / capSqft))
  )

proc concreteSlab*(lengthFt, widthFt, thicknessIn, wastePct: float): ConcreteSlabResult =
  if lengthFt <= 0.0 or widthFt <= 0.0 or thicknessIn <= 0.0 or wastePct < 0.0: return
  let baseCf = lengthFt * widthFt * (thicknessIn / 12.0)
  let totalCf = baseCf * (1.0 + wastePct / 100.0)
  ConcreteSlabResult(
    ok: true,
    areaSqft: roundTo(lengthFt * widthFt, 2),
    baseCubicFeet: roundTo(baseCf, 2),
    totalCubicFeet: roundTo(totalCf, 2),
    totalCubicYards: roundTo(totalCf / CuftPerCuyd, 3),
    bags60lb: ceilClean(totalCf / 0.45),
    bags80lb: ceilClean(totalCf / 0.60)
  )

proc sonotubeConcrete*(diameterIn, depthIn: float, tubeCount: int, wastePct: float): SonotubeConcreteResult =
  if diameterIn <= 0.0 or depthIn <= 0.0 or tubeCount <= 0 or wastePct < 0.0: return
  let rFt = (diameterIn / 12.0) / 2.0
  let hFt = depthIn / 12.0
  let perTube = PiVal * rFt * rFt * hFt
  let total = perTube * float(tubeCount) * (1.0 + wastePct / 100.0)
  SonotubeConcreteResult(
    ok: true,
    tubeCount: tubeCount,
    cubicFeetPerTube: roundTo(perTube, 3),
    totalCubicFeet: roundTo(total, 3),
    totalCubicYards: roundTo(total / CuftPerCuyd, 3),
    bags80lb: ceilClean(total / 0.60)
  )

proc asphaltTonnage*(lengthFt, widthFt, depthIn, densityLbCf, wastePct: float): AsphaltTonnageResult =
  if lengthFt <= 0.0 or widthFt <= 0.0 or depthIn <= 0.0 or densityLbCf <= 0.0 or wastePct < 0.0: return
  let cuft = lengthFt * widthFt * (depthIn / 12.0) * (1.0 + wastePct / 100.0)
  AsphaltTonnageResult(
    ok: true,
    areaSqft: roundTo(lengthFt * widthFt, 2),
    cubicYards: roundTo(cuft / CuftPerCuyd, 3),
    estimatedTons: roundTo((cuft * densityLbCf) / 2000.0, 2)
  )

proc deckBoards*(deckLenFt, deckWidFt, boardWidIn, gapIn, boardLenFt, wastePct: float): DeckBoardsResult =
  if deckLenFt <= 0.0 or deckWidFt <= 0.0 or boardWidIn <= 0.0 or gapIn < 0.0 or boardLenFt <= 0.0 or wastePct < 0.0: return
  let rows = ceilClean((deckWidFt * 12.0) / (boardWidIn + gapIn))
  let linFt = float(rows) * deckLenFt * (1.0 + wastePct / 100.0)
  DeckBoardsResult(
    ok: true,
    deckAreaSqft: roundTo(deckLenFt * deckWidFt, 2),
    boardRows: rows,
    totalLinearFeet: roundTo(linFt, 2),
    boardsNeeded: ceilClean(linFt / boardLenFt)
  )

proc railingBalusters*(railLenFt, balusterWidIn, maxGapIn: float): RailingBalustersResult =
  if railLenFt <= 0.0 or balusterWidIn <= 0.0 or maxGapIn <= 0.0: return
  let runIn = railLenFt * 12.0
  let n = max(1, ceilClean((runIn - maxGapIn) / (balusterWidIn + maxGapIn)))
  let gap = (runIn - float(n) * balusterWidIn) / float(n + 1)
  RailingBalustersResult(
    ok: true,
    balustersNeeded: n,
    actualClearSpacingIn: roundTo(gap, 3),
    onCenterSpacingIn: roundTo(gap + balusterWidIn, 3)
  )

proc fenceMaterials*(runFt, postSpFt: float, railsSec: int, picketWidIn, picketGapIn: float, bagsPost: int, wastePct: float): FenceMaterialsResult =
  if runFt <= 0.0 or postSpFt <= 0.0 or railsSec <= 0 or picketWidIn <= 0.0 or picketGapIn < 0.0 or bagsPost < 0 or wastePct < 0.0: return
  let secs = ceilClean(runFt / postSpFt)
  let posts = secs + 1
  let basePickets = float(ceilClean((runFt * 12.0) / (picketWidIn + picketGapIn)))
  FenceMaterialsResult(
    ok: true,
    sections: secs,
    postsNeeded: posts,
    railsNeeded: secs * railsSec,
    picketsNeeded: ceilClean(basePickets * (1.0 + wastePct / 100.0)),
    concreteBagsNeeded: posts * bagsPost
  )

proc boardFeet*(thicknessIn, widthIn, lengthFt: float, qty: int): BoardFeetResult =
  if thicknessIn <= 0.0 or widthIn <= 0.0 or lengthFt <= 0.0 or qty <= 0: return
  let perPc = (thicknessIn * widthIn * lengthFt) / 12.0
  BoardFeetResult(
    ok: true,
    boardFeetPerPiece: roundTo(perPc, 3),
    totalBoardFeet: roundTo(perPc * float(qty), 3),
    quantity: qty
  )

proc stairGeometry*(totalRiseIn, targetRiserIn, treadDepthIn: float): StairGeometryResult =
  if totalRiseIn <= 0.0 or targetRiserIn <= 0.0 or treadDepthIn <= 0.0: return
  let risers = max(1, int(math.round(totalRiseIn / targetRiserIn)))
  let treads = max(0, risers - 1)
  let totalRun = float(treads) * treadDepthIn
  StairGeometryResult(
    ok: true,
    riserCount: risers,
    actualRiserIn: roundTo(totalRiseIn / float(risers), 3),
    treadCount: treads,
    treadDepthIn: roundTo(treadDepthIn, 2),
    totalRunIn: roundTo(totalRun, 2),
    stringerLengthIn: roundTo(hypot(totalRiseIn, totalRun), 2)
  )

proc wheelchairRampSlope*(riseIn, slopeDen, maxRunFt: float): WheelchairRampResult =
  if riseIn <= 0.0 or slopeDen <= 0.0 or maxRunFt <= 0.0: return
  let runIn = riseIn * slopeDen
  let runFt = runIn / 12.0
  WheelchairRampResult(
    ok: true,
    runInches: roundTo(runIn, 2),
    runFeet: roundTo(runFt, 2),
    angleDegrees: roundTo(arctan2(1.0, slopeDen) * (180.0 / PiVal), 2),
    intermediateLandings: max(0, ceilClean(runFt / maxRunFt) - 1)
  )

proc paintCoverage*(wallSqft: float, coats: int, covPerGal, openingsSqft: float): PaintCoverageResult =
  if wallSqft <= 0.0 or openingsSqft < 0.0 or openingsSqft >= wallSqft or coats <= 0 or covPerGal <= 0.0: return
  let net = wallSqft - openingsSqft
  let total = net * float(coats)
  let gal = total / covPerGal
  PaintCoverageResult(
    ok: true,
    netAreaSqft: roundTo(net, 2),
    totalCoatAreaSqft: roundTo(total, 2),
    exactGallons: roundTo(gal, 2),
    gallonsToBuy: ceilClean(gal),
    quartsEquivalent: ceilClean(gal * 4.0)
  )

proc drywallSheets*(areaSqft, shLenFt, shWidFt, wastePct: float): DrywallSheetsResult =
  if areaSqft <= 0.0 or shLenFt <= 0.0 or shWidFt <= 0.0 or wastePct < 0.0: return
  let shSqft = shLenFt * shWidFt
  let total = areaSqft * (1.0 + wastePct / 100.0)
  let sheets = ceilClean(total / shSqft)
  DrywallSheetsResult(
    ok: true,
    totalAreaSqft: roundTo(total, 2),
    sheetAreaSqft: roundTo(shSqft, 2),
    sheetsNeeded: sheets,
    jointTapeFeet: ceilClean(float(sheets) * (shLenFt + shWidFt)),
    screwsEstimated: sheets * 32
  )

proc tileAndMortar*(areaSqft, tileLenIn, tileWidIn, wastePct, mortarBagSqft, groutBagSqft: float): TileAndMortarResult =
  if areaSqft <= 0.0 or tileLenIn <= 0.0 or tileWidIn <= 0.0 or wastePct < 0.0 or mortarBagSqft <= 0.0 or groutBagSqft <= 0.0: return
  let tileSqft = (tileLenIn * tileWidIn) / 144.0
  let total = areaSqft * (1.0 + wastePct / 100.0)
  TileAndMortarResult(
    ok: true,
    totalAreaSqft: roundTo(total, 2),
    tilesNeeded: ceilClean(total / tileSqft),
    thinset50lbBags: ceilClean(total / mortarBagSqft),
    grout10lbBags: ceilClean(total / groutBagSqft)
  )

proc backsplashTile*(widthIn, heightIn, tileLenIn, tileWidIn, wastePct: float): BacksplashTileResult =
  if widthIn <= 0.0 or heightIn <= 0.0 or tileLenIn <= 0.0 or tileWidIn <= 0.0 or wastePct < 0.0: return
  let net = (widthIn * heightIn) / 144.0
  let total = net * (1.0 + wastePct / 100.0)
  let tileSqft = (tileLenIn * tileWidIn) / 144.0
  BacksplashTileResult(
    ok: true,
    netAreaSqft: roundTo(net, 2),
    totalAreaSqft: roundTo(total, 2),
    tilesNeeded: ceilClean(total / tileSqft)
  )

proc hardwoodFlooring*(lengthFt, widthFt, sqftPerBox, wastePct: float): HardwoodFlooringResult =
  if lengthFt <= 0.0 or widthFt <= 0.0 or sqftPerBox <= 0.0 or wastePct < 0.0: return
  let net = lengthFt * widthFt
  let total = net * (1.0 + wastePct / 100.0)
  HardwoodFlooringResult(
    ok: true,
    netAreaSqft: roundTo(net, 2),
    totalAreaSqft: roundTo(total, 2),
    boxesNeeded: ceilClean(total / sqftPerBox)
  )

proc carpetArea*(lengthFt, widthFt, rollWidFt, wastePct: float): CarpetAreaResult =
  if lengthFt <= 0.0 or widthFt <= 0.0 or rollWidFt <= 0.0 or wastePct < 0.0: return
  let total = lengthFt * widthFt * (1.0 + wastePct / 100.0)
  CarpetAreaResult(
    ok: true,
    totalSqft: roundTo(total, 2),
    totalSqyd: roundTo(total / 9.0, 2),
    linearFeetOfRoll: roundTo(total / rollWidFt, 2)
  )

proc atticInsulation*(areaSqft, targetR, existingR, rPerIn, bagSqft: float): AtticInsulationResult =
  if areaSqft <= 0.0 or targetR <= 0.0 or existingR < 0.0 or rPerIn <= 0.0 or bagSqft <= 0.0: return
  let addedR = max(0.0, targetR - existingR)
  AtticInsulationResult(
    ok: true,
    addedRValue: roundTo(addedR, 1),
    addedDepthIn: roundTo(addedR / rPerIn, 2),
    bagsNeeded: if addedR <= 0.0: 0 else: ceilClean(areaSqft / bagSqft)
  )

proc btuHvacSizing*(condSqft, ceilFt, btuPerSqft: float): BtuHvacResult =
  if condSqft <= 0.0 or ceilFt <= 0.0 or btuPerSqft <= 0.0: return
  let btu = condSqft * btuPerSqft * (ceilFt / 8.0)
  let tons = btu / 12000.0
  BtuHvacResult(
    ok: true,
    estimatedBtuPerHr: int(math.round(btu)),
    estimatedTons: roundTo(tons, 2),
    nominalHalfTonStep: roundTo(float(ceilClean(tons * 2.0)) / 2.0, 1)
  )

proc cfmAirflow*(lengthFt, widthFt, heightFt, ach: float): CfmAirflowResult =
  if lengthFt <= 0.0 or widthFt <= 0.0 or heightFt <= 0.0 or ach <= 0.0: return
  let vol = lengthFt * widthFt * heightFt
  CfmAirflowResult(
    ok: true,
    roomVolumeCuft: roundTo(vol, 2),
    requiredCfm: roundTo((vol * ach) / 60.0, 1)
  )

proc bathroomExhaustFan*(areaSqft, ceilFt: float): BathroomExhaustFanResult =
  if areaSqft <= 0.0 or ceilFt <= 0.0: return
  let byAch = (areaSqft * ceilFt * 8.0) / 60.0
  let rec = max(50.0, max(areaSqft, byAch))
  BathroomExhaustFanResult(
    ok: true,
    cfmByArea: roundTo(areaSqft, 1),
    cfmBy8Ach: roundTo(byAch, 1),
    recommendedMinCfm: ceilClean(rec)
  )

proc dehumidifierSizing*(areaSqft: float, dampness: string): DehumidifierResult =
  if areaSqft <= 0.0: return
  let factor = case dampness.strip().toLowerAscii()
    of "mild": 0.025
    of "moderate": 0.035
    of "very_damp": 0.050
    of "wet": 0.065
    else: return
  DehumidifierResult(
    ok: true,
    areaSqft: roundTo(areaSqft, 2),
    recommendedPintsPerDay: ceilClean(max(20.0, areaSqft * factor))
  )

proc waterHeaterSizing*(occupants, showers, faucets: int, showerGpm, faucetGpm: float): WaterHeaterResult =
  if occupants <= 0 or showers < 0 or faucets < 0 or showerGpm <= 0.0 or faucetGpm <= 0.0: return
  WaterHeaterResult(
    ok: true,
    occupants: occupants,
    peakDemandGpm: roundTo(float(showers) * showerGpm + float(faucets) * faucetGpm, 2),
    recommendedTankFhrGallons: max(40, 20 + occupants * 12 + showers * 10)
  )

proc electricalPanelLoad*(condSqft: float, smallApp, laundry: int, fixedVa, voltage: float): ElectricalPanelLoadResult =
  if condSqft <= 0.0 or smallApp < 0 or laundry < 0 or fixedVa < 0.0 or voltage <= 0.0: return
  let generalVa = condSqft * 3.0 + float(smallApp + laundry) * 1500.0
  let demandGen = min(3000.0, generalVa) + max(0.0, generalVa - 3000.0) * 0.35
  let totalVa = demandGen + fixedVa
  ElectricalPanelLoadResult(
    ok: true,
    generalConnectedVa: int(math.round(generalVa)),
    generalDemandVa: int(math.round(demandGen)),
    totalDemandVa: int(math.round(totalVa)),
    estimatedAmps: roundTo(totalVa / voltage, 1)
  )

proc solarBatterySizing*(dailyKwh, backupDays, dod, rte: float): SolarBatteryResult =
  if dailyKwh <= 0.0 or backupDays <= 0.0 or dod <= 0.0 or dod > 1.0 or rte <= 0.0 or rte > 1.0: return
  let usable = dailyKwh * backupDays
  SolarBatteryResult(
    ok: true,
    usableKwhRequired: roundTo(usable, 2),
    nominalBatteryKwh: roundTo(usable / (dod * rte), 2)
  )

proc mulchVolume*(areaSqft, depthIn, bagCuft: float): MulchVolumeResult =
  if areaSqft <= 0.0 or depthIn <= 0.0 or bagCuft <= 0.0: return
  let cuft = areaSqft * (depthIn / 12.0)
  MulchVolumeResult(
    ok: true,
    cubicFeet: roundTo(cuft, 2),
    cubicYards: roundTo(cuft / CuftPerCuyd, 3),
    bagsNeeded: ceilClean(cuft / bagCuft)
  )

proc gravelVolume*(lengthFt, widthFt, depthIn, tonsPerCy, wastePct: float): GravelVolumeResult =
  if lengthFt <= 0.0 or widthFt <= 0.0 or depthIn <= 0.0 or tonsPerCy <= 0.0 or wastePct < 0.0: return
  let cuyd = (lengthFt * widthFt * (depthIn / 12.0) / CuftPerCuyd) * (1.0 + wastePct / 100.0)
  GravelVolumeResult(
    ok: true,
    areaSqft: roundTo(lengthFt * widthFt, 2),
    cubicYards: roundTo(cuyd, 3),
    estimatedTons: roundTo(cuyd * tonsPerCy, 2)
  )

proc artificialTurfArea*(lengthFt, widthFt, rollWidFt, infillPsf, wastePct: float): ArtificialTurfResult =
  if lengthFt <= 0.0 or widthFt <= 0.0 or rollWidFt <= 0.0 or infillPsf < 0.0 or wastePct < 0.0: return
  let net = lengthFt * widthFt
  let total = net * (1.0 + wastePct / 100.0)
  ArtificialTurfResult(
    ok: true,
    netAreaSqft: roundTo(net, 2),
    totalAreaSqft: roundTo(total, 2),
    rollLinearFeet: roundTo(total / rollWidFt, 2),
    infillPounds: roundTo(net * infillPsf, 1)
  )

proc grassSeed*(areaSqft, lbsPer1000: float): GrassSeedResult =
  if areaSqft <= 0.0 or lbsPer1000 <= 0.0: return
  GrassSeedResult(
    ok: true,
    areaSqft: roundTo(areaSqft, 2),
    seedPounds: roundTo((areaSqft / 1000.0) * lbsPer1000, 2)
  )

proc poolPumpSizing*(poolGal, turnoverHrs: float): PoolPumpResult =
  if poolGal <= 0.0 or turnoverHrs <= 0.0: return
  PoolPumpResult(
    ok: true,
    poolGallons: roundTo(poolGal, 1),
    turnoverHours: roundTo(turnoverHrs, 2),
    requiredGpm: roundTo(poolGal / (turnoverHrs * 60.0), 2)
  )

proc squareFootage*(lengthFt, widthFt: float): SquareFootageResult =
  if lengthFt <= 0.0 or widthFt <= 0.0: return
  let sqft = lengthFt * widthFt
  SquareFootageResult(
    ok: true,
    squareFeet: roundTo(sqft, 2),
    squareYards: roundTo(sqft / 9.0, 3),
    squareMeters: roundTo(sqft / SqftPerSqm, 3),
    acres: roundTo(sqft / SqftPerAcre, 5)
  )

proc cubicYards*(lengthFt, widthFt, depthFt: float): CubicYardsResult =
  if lengthFt <= 0.0 or widthFt <= 0.0 or depthFt <= 0.0: return
  let cuft = lengthFt * widthFt * depthFt
  CubicYardsResult(
    ok: true,
    cubicFeet: roundTo(cuft, 3),
    cubicYards: roundTo(cuft / CuftPerCuyd, 3),
    cubicMeters: roundTo(cuft / CuftPerCum, 3)
  )

proc pipeVolume*(innerDiamIn, lengthFt: float): PipeVolumeResult =
  if innerDiamIn <= 0.0 or lengthFt <= 0.0: return
  let rFt = (innerDiamIn / 12.0) / 2.0
  let cuft = PiVal * rFt * rFt * lengthFt
  let gal = cuft * GalPerCuft
  PipeVolumeResult(
    ok: true,
    cubicFeet: roundTo(cuft, 4),
    usGallons: roundTo(gal, 3),
    liters: roundTo(gal * LitersPerGal, 3)
  )

proc tankVolumeCylinder*(diamFt, heightFt: float): TankVolumeResult =
  if diamFt <= 0.0 or heightFt <= 0.0: return
  let rFt = diamFt / 2.0
  let cuft = PiVal * rFt * rFt * heightFt
  let gal = cuft * GalPerCuft
  TankVolumeResult(
    ok: true,
    cubicFeet: roundTo(cuft, 2),
    usGallons: roundTo(gal, 2),
    liters: roundTo(gal * LitersPerGal, 2)
  )

# =============================================================================
# OHQS v1.16.0 Offline Adaptive-Field, Printable-ASCII & Widened §3.5 Validators
# =============================================================================

proc ohqsIsPrintableAscii*(text: string): bool =
  for ch in text:
    let c = ord(ch)
    if c < 32 or c > 126:
      return false
  true

proc ohqsHasPriceFigure*(text: string): bool =
  for i in 0 ..< (text.len - 1):
    if text[i] == '$' and text[i + 1] in {'0'..'9'}:
      return true
  false

proc hasUnnegatedPhrase(low, phrase: string): bool =
  var startIdx = 0
  while startIdx < low.len:
    let pos = low.find(phrase, startIdx)
    if pos < 0: break
    var negated = false
    for prefix in ["never ", "don't ", "nunca ", "not ", "sin ", "no "]:
      if pos >= prefix.len and low[pos - prefix.len ..< pos] == prefix:
        negated = true
        break
    if not negated:
      return true
    startIdx = pos + 1
  false

proc ohqsHasUnsafeSafetyPrompt*(text: string): bool =
  let low = text.toLowerAscii()
  for phrase in [
    "open the panel", "open the breaker", "open the hinged", "open the outer",
    "open only the", "remove the panel cover",
    "abra la puerta", "abra solo la puerta", "abrir el panel", "abrir la puerta del panel"
  ]:
    if hasUnnegatedPhrase(low, phrase):
      return true
  for phrase in [
    "inside the breaker", "dentro del panel",
    "walk slowly from the leak origin through every wet room",
    "recorra lentamente desde el origen de la fuga por cada habitaci",
    "with outer door open", "con la puerta abatible abierta",
    "stamped on the main breaker", "printed on the main breaker",
    "stamped on the main shutoff", "printed on the main shutoff",
    "grabado en la palanca del interruptor principal",
    "impreso en el interruptor principal",
    "count breaker handles visible inside the outer door",
    "cuente los interruptores visibles dentro de la puerta exterior",
    "printed on top switch", "if visible on handle",
    "if printed on main breaker", "brand on the panel door label"
  ]:
    if phrase in low:
      return true
  false

proc ohqsIsValidComplexityTier*(tier: string): bool =
  tier in ["light", "standard", "heavy"]

proc ohqsIsValidPermitRelevance*(rel: string): bool =
  rel in ["none", "conditional", "typical"]

proc ohqsIsAllowedState*(stateCode: string): bool =
  if stateCode.len != 2: return false
  if stateCode in ["UT", "NJ", "CT", "RI", "ID"]: return false
  stateCode[0] in {'A'..'Z'} and stateCode[1] in {'A'..'Z'}

proc ohqsIsValidPackId*(packId: string): bool =
  let parts = packId.split('.')
  if parts.len != 2 or parts[0].len == 0: return false
  parts[1] in ["repair", "replacement", "installation", "renovation", "maintenance"]

proc ohqsIsOfficialOverlayUrl*(url: string): bool =
  let low = url.strip().toLowerAscii()
  if not low.startsWith("https://") or "cornell" in low:
    return false
  let rest = low[8 .. ^1]
  let slashPos = rest.find('/')
  let host = if slashPos >= 0: rest[0 ..< slashPos] else: rest
  if host.endsWith(".gov") or host.endsWith(".fl.us"):
    return true
  host in [
    "flrules.org",
    "www.davenportiowa.com",
    "www.houstonpermittingcenter.org",
    "dallascityhall.com",
    "www.denvergov.org"
  ]
