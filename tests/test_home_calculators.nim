import std/[strutils, unittest]
import ../src/home_calculators

proc approx(a, b: float): bool = abs(a - b) <= 1.0e-9

suite "InstaBids Home Calculators (Nim 2.2 · OHQS v1.16.0)":
  test "catalog metadata & 36 calculators":
    check PackageVersion == "1.0.0"
    check OhqsVersion == "1.16.0"
    check CalculatorCount == 36
    let catalog = listCalculators()
    check catalog.len == 36
    for item in catalog:
      check item.webUrl.startsWith("https://instabids.ai/us/calculators")

  test "all 36 pure-math calculators (22-language numeric parity)":
    let rp = roofPitch(6.0, 12.0)
    check rp.ok and approx(rp.risePer12, 6.0) and approx(rp.angleDegrees, 26.57)
    check approx(rp.slopePercent, 50.0) and approx(rp.pitchMultiplier, 1.118)

    let rs = roofSquares(2000.0, 6.0, 10.0, 3, 400.0)
    check rs.ok and approx(rs.roofingSquares, 24.6) and rs.shingleBundles == 74 and rs.underlaymentRolls == 7

    let sm = sidingMaterials(1200.0, 150.0, 10.0, 10.0)
    check sm.ok and approx(sm.netSqft, 1050.0) and approx(sm.sidingSquares, 11.55) and sm.panelsNeeded == 116

    let gd = gutterDownspoutSizing(1500.0, 4.0, 600.0)
    check gd.ok and approx(gd.peakRunoffGpm, 62.34) and gd.recommendedDownspouts == 3

    let cs = concreteSlab(20.0, 10.0, 4.0, 10.0)
    check cs.ok and approx(cs.areaSqft, 200.0) and approx(cs.totalCubicYards, 2.716) and cs.bags80lb == 123

    let sc = sonotubeConcrete(12.0, 36.0, 4, 10.0)
    check sc.ok and sc.tubeCount == 4 and sc.bags80lb == 18

    let at = asphaltTonnage(40.0, 12.0, 3.0, 145.0, 5.0)
    check at.ok and approx(at.areaSqft, 480.0) and approx(at.estimatedTons, 9.14)

    let db = deckBoards(16.0, 12.0, 5.5, 0.125, 12.0, 10.0)
    check db.ok and db.boardRows == 26 and db.boardsNeeded == 39

    let rb = railingBalusters(10.0, 1.5, 4.0)
    check rb.ok and rb.balustersNeeded == 22 and rb.actualClearSpacingIn <= 4.0

    let fm = fenceMaterials(100.0, 8.0, 3, 5.5, 0.25, 2, 10.0)
    check fm.ok and fm.sections == 13 and fm.postsNeeded == 14 and fm.railsNeeded == 39 and fm.concreteBagsNeeded == 28

    let bf = boardFeet(2.0, 6.0, 10.0, 8)
    check bf.ok and approx(bf.boardFeetPerPiece, 10.0) and approx(bf.totalBoardFeet, 80.0)

    let sg = stairGeometry(108.0, 7.25, 10.5)
    check sg.ok and sg.riserCount == 15 and sg.treadCount == 14 and approx(sg.totalRunIn, 147.0)

    let wr = wheelchairRampSlope(24.0, 12.0, 30.0)
    check wr.ok and approx(wr.runFeet, 24.0) and wr.intermediateLandings == 0

    let pc = paintCoverage(800.0, 2, 350.0, 100.0)
    check pc.ok and approx(pc.netAreaSqft, 700.0) and pc.gallonsToBuy == 4

    let ds = drywallSheets(640.0, 8.0, 4.0, 10.0)
    check ds.ok and ds.sheetsNeeded == 22 and ds.screwsEstimated == 704

    let tm = tileAndMortar(200.0, 12.0, 12.0, 10.0, 80.0, 100.0)
    check tm.ok and tm.tilesNeeded == 220 and tm.thinset50lbBags == 3 and tm.grout10lbBags == 3

    let bt = backsplashTile(120.0, 18.0, 6.0, 3.0, 15.0)
    check bt.ok and approx(bt.netAreaSqft, 15.0) and bt.tilesNeeded == 138

    let hf = hardwoodFlooring(20.0, 15.0, 20.0, 10.0)
    check hf.ok and approx(hf.netAreaSqft, 300.0) and hf.boxesNeeded == 17

    let ca = carpetArea(15.0, 12.0, 12.0, 10.0)
    check ca.ok and approx(ca.totalSqft, 198.0) and approx(ca.totalSqyd, 22.0) and approx(ca.linearFeetOfRoll, 16.5)

    let ai = atticInsulation(1200.0, 49.0, 14.0, 3.5, 40.0)
    check ai.ok and approx(ai.addedRValue, 35.0) and approx(ai.addedDepthIn, 10.0) and ai.bagsNeeded == 30

    let hv = btuHvacSizing(2000.0, 8.0, 25.0)
    check hv.ok and hv.estimatedBtuPerHr == 50000 and approx(hv.nominalHalfTonStep, 4.5)

    let cfm = cfmAirflow(20.0, 15.0, 8.0, 6.0)
    check cfm.ok and approx(cfm.roomVolumeCuft, 2400.0) and approx(cfm.requiredCfm, 240.0)

    let fan = bathroomExhaustFan(80.0, 9.0)
    check fan.ok and fan.recommendedMinCfm == 96

    let deh = dehumidifierSizing(1000.0, "moderate")
    check deh.ok and deh.recommendedPintsPerDay == 35

    let wh = waterHeaterSizing(4, 2, 1, 2.0, 1.0)
    check wh.ok and approx(wh.peakDemandGpm, 5.0) and wh.recommendedTankFhrGallons == 88

    let ep = electricalPanelLoad(2000.0, 2, 1, 10000.0, 240.0)
    check ep.ok and ep.generalConnectedVa == 10500 and ep.generalDemandVa == 5625 and ep.totalDemandVa == 15625
    check approx(ep.estimatedAmps, 65.1)

    let sb = solarBatterySizing(30.0, 1.0, 0.85, 0.90)
    check sb.ok and approx(sb.usableKwhRequired, 30.0) and approx(sb.nominalBatteryKwh, 39.22)

    let mv = mulchVolume(400.0, 3.0, 2.0)
    check mv.ok and approx(mv.cubicFeet, 100.0) and mv.bagsNeeded == 50

    let gv = gravelVolume(20.0, 10.0, 4.0, 1.4, 10.0)
    check gv.ok and approx(gv.cubicYards, 2.716) and approx(gv.estimatedTons, 3.8)

    let atf = artificialTurfArea(30.0, 15.0, 15.0, 1.5, 10.0)
    check atf.ok and approx(atf.netAreaSqft, 450.0) and approx(atf.rollLinearFeet, 33.0) and approx(atf.infillPounds, 675.0)

    let gs = grassSeed(5000.0, 5.0)
    check gs.ok and approx(gs.seedPounds, 25.0)

    let pp = poolPumpSizing(15000.0, 8.0)
    check pp.ok and approx(pp.requiredGpm, 31.25)

    let sf = squareFootage(40.0, 25.0)
    check sf.ok and approx(sf.squareFeet, 1000.0) and approx(sf.squareYards, 111.111)

    let cy = cubicYards(9.0, 6.0, 3.0)
    check cy.ok and approx(cy.cubicFeet, 162.0) and approx(cy.cubicYards, 6.0)

    let pv = pipeVolume(4.0, 100.0)
    check pv.ok and pv.usGallons > 65.0 and pv.liters > 245.0

    let tv = tankVolumeCylinder(6.0, 8.0)
    check tv.ok and tv.usGallons > 1690.0 and tv.liters > 6400.0

  test "input validation and OHQS v1.16.0 adaptive, ASCII & widened §3.5 checks":
    check not concreteSlab(-1.0, 10.0, 4.0, 10.0).ok
    check not dehumidifierSizing(500.0, "flooded").ok
    check not solarBatterySizing(20.0, 1.0, 1.2, 0.9).ok

    check ohqsIsValidPackId("mini_split.installation")
    check ohqsIsValidPackId("tankless_water_heater.installation")
    check ohqsIsValidPackId("sump_pump.installation")
    check ohqsIsValidPackId("whole_house_rewire.replacement")
    check not ohqsIsValidPackId("bad_pack")

    check ohqsIsValidComplexityTier("light") and ohqsIsValidComplexityTier("heavy")
    check not ohqsIsValidComplexityTier("extreme")

    check ohqsIsValidPermitRelevance("none") and ohqsIsValidPermitRelevance("typical")
    check not ohqsIsValidPermitRelevance("maybe")

    check ohqsIsAllowedState("AZ") and ohqsIsAllowedState("DC")
    check not ohqsIsAllowedState("UT") and not ohqsIsAllowedState("NJ")

    check ohqsIsOfficialOverlayUrl("https://www.phoenix.gov/content/dam/phoenix/pddsite/2024-ibc-ch1.pdf")
    check not ohqsIsOfficialOverlayUrl("https://example.com/permit")

    check ohqsIsPrintableAscii("Dry-footing photo - never open the panel door.")
    check not ohqsIsPrintableAscii("Em dash \xe2\x80\x94 not ASCII")

    let priceStr = "Estimate " & chr(36) & "500"
    check ohqsHasPriceFigure(priceStr)
    check not ohqsHasPriceFigure("Zero invented prices")

    check not ohqsHasUnsafeSafetyPrompt("Use inspection report (never open the panel door).")
    check ohqsHasUnsafeSafetyPrompt("Please open the panel to take a photo.")
    check ohqsHasUnsafeSafetyPrompt("Walk slowly from the leak origin through every wet room.")
    check ohqsHasUnsafeSafetyPrompt("Recorra lentamente desde el origen de la fuga por cada habitacion.")
    check ohqsHasUnsafeSafetyPrompt("Lea el valor grabado en la palanca del interruptor principal.")
    check ohqsHasUnsafeSafetyPrompt("Cuente los interruptores visibles dentro de la puerta exterior.")
