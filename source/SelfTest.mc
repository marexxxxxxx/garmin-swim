import Toybox.Lang;
import Toybox.Test;

function testAbsFloat(value as Float) as Float {
    if (value < 0.0) {
        return -value;
    }
    return value;
}

function testApprox(logger as Test.Logger, actual as Float, expected as Float, label as String) as Boolean {
    if (testAbsFloat(actual - expected) >= 0.001) {
        logger.error(label + ": expected " + expected + ", got " + actual);
        return false;
    }
    return true;
}

function testExpect(logger as Test.Logger, condition as Boolean, label as String) as Boolean {
    if (!condition) {
        logger.error(label);
        return false;
    }
    return true;
}

(:test)
function testPredictorNoHistoryDoesNotBuzz(logger as Test.Logger) as Boolean {
    Predictor.reset();

    var ok = testApprox(logger, Predictor.buzzElapsedSeconds(), -1.0, "buzzElapsedSeconds without history");
    ok = testExpect(logger, Predictor.shouldBuzz(0.0) == false, "shouldBuzz(0.0) without history must be false") && ok;
    ok = testExpect(logger, Predictor.shouldBuzz(100.0) == false, "shouldBuzz(100.0) without history must be false") && ok;
    return ok;
}

(:test)
function testPredictorBuzzTimeAfterEqualLaps(logger as Test.Logger) as Boolean {
    Predictor.reset();
    Predictor.recordLength(30.0);
    Predictor.recordLength(30.0);

    var ok = testApprox(logger, Predictor.buzzElapsedSeconds(), 26.0, "two 30s laps with 4s lead");
    ok = testExpect(logger, Predictor.shouldBuzz(25.9) == false, "shouldBuzz(25.9) must be false") && ok;
    ok = testExpect(logger, Predictor.shouldBuzz(26.0) == true, "shouldBuzz(26.0) must be true") && ok;
    ok = testExpect(logger, Predictor.shouldBuzz(27.0) == false, "second shouldBuzz in same lap must be false") && ok;
    return ok;
}

(:test)
function testPredictorRecordLengthClearsFlagAndUpdatesAverage(logger as Test.Logger) as Boolean {
    Predictor.reset();
    Predictor.recordLength(30.0);
    Predictor.recordLength(30.0);

    var ok = testExpect(logger, Predictor.shouldBuzz(26.0) == true, "first lap must buzz at 26.0");
    Predictor.recordLength(31.0);

    ok = testApprox(logger, Predictor.buzzElapsedSeconds(), 26.3333, "average of 30,30,31 minus 4s lead") && ok;
    ok = testExpect(logger, Predictor.shouldBuzz(26.3) == false, "shouldBuzz(26.3) must be false") && ok;
    ok = testExpect(logger, Predictor.shouldBuzz(26.4) == true, "new lap must buzz again at 26.4") && ok;
    ok = testExpect(logger, Predictor.shouldBuzz(28.0) == false, "only once per new lap") && ok;
    return ok;
}

(:test)
function testPredictorOutlierIsDampedInAverage(logger as Test.Logger) as Boolean {
    Predictor.reset();
    Predictor.recordLength(30.0);
    Predictor.recordLength(30.0);
    Predictor.recordLength(60.0);

    var ok = testApprox(logger, Predictor.buzzElapsedSeconds(), 36.0, "average of 30,30,60 is 40 minus 4s lead");
    ok = testExpect(logger, Predictor.shouldBuzz(35.9) == false, "shouldBuzz(35.9) must be false") && ok;
    ok = testExpect(logger, Predictor.shouldBuzz(36.0) == true, "shouldBuzz(36.0) must be true") && ok;
    return ok;
}

(:test)
function testPredictorRollingWindowKeepsLastFiveLaps(logger as Test.Logger) as Boolean {
    Predictor.reset();
    for (var i = 0; i < 5; i++) {
        Predictor.recordLength(20.0);
    }
    var ok = testApprox(logger, Predictor.buzzElapsedSeconds(), 16.0, "five 20s laps");

    Predictor.recordLength(40.0);
    Predictor.recordLength(40.0);
    ok = testApprox(logger, Predictor.buzzElapsedSeconds(), 24.0, "oldest 20s laps drop out (avg 28)") && ok;

    Predictor.recordLength(40.0);
    Predictor.recordLength(40.0);
    Predictor.recordLength(40.0);
    ok = testApprox(logger, Predictor.buzzElapsedSeconds(), 36.0, "window contains only five 40s laps") && ok;
    return ok;
}

(:test)
function testPredictorConfigureChangesLeadTime(logger as Test.Logger) as Boolean {
    Predictor.reset();
    Predictor.recordLength(30.0);
    Predictor.recordLength(30.0);

    Predictor.configure(2.0);
    var ok = testApprox(logger, Predictor.buzzElapsedSeconds(), 28.0, "lead 2s gives 28.0");
    ok = testExpect(logger, Predictor.shouldBuzz(27.9) == false, "shouldBuzz(27.9) with lead 2s must be false") && ok;
    ok = testExpect(logger, Predictor.shouldBuzz(28.0) == true, "shouldBuzz(28.0) with lead 2s must be true") && ok;

    Predictor.configure(3.0);
    ok = testApprox(logger, Predictor.buzzElapsedSeconds(), 27.0, "configure keeps history and updates lead") && ok;
    ok = testExpect(logger, Predictor.shouldBuzz(28.0) == false, "configure must not clear already-buzzed flag") && ok;
    return ok;
}

(:test)
function testPredictorNegativeLeadIsClampedToZero(logger as Test.Logger) as Boolean {
    Predictor.reset();
    Predictor.recordLength(30.0);
    Predictor.recordLength(30.0);

    Predictor.configure(-5.0);
    var ok = testApprox(logger, Predictor.buzzElapsedSeconds(), 30.0, "negative lead clamps to 0");
    ok = testExpect(logger, Predictor.shouldBuzz(29.9) == false, "shouldBuzz(29.9) must be false") && ok;
    ok = testExpect(logger, Predictor.shouldBuzz(30.0) == true, "shouldBuzz(30.0) must be true") && ok;
    return ok;
}

(:test)
function testPredictorLeadLongerThanAverageClampsToZero(logger as Test.Logger) as Boolean {
    Predictor.reset();
    Predictor.recordLength(30.0);
    Predictor.recordLength(30.0);

    Predictor.configure(45.0);
    var ok = testApprox(logger, Predictor.buzzElapsedSeconds(), 0.0, "lead longer than average clamps to 0");
    ok = testExpect(logger, Predictor.shouldBuzz(0.0) == true, "must buzz at elapsed 0") && ok;
    ok = testExpect(logger, Predictor.shouldBuzz(0.0) == false, "must buzz only once at elapsed 0") && ok;
    return ok;
}

(:test)
function testPredictorIgnoresInvalidLapDurations(logger as Test.Logger) as Boolean {
    Predictor.reset();
    Predictor.recordLength(0.0);
    Predictor.recordLength(-5.0);

    var ok = testApprox(logger, Predictor.buzzElapsedSeconds(), -1.0, "invalid laps create no history");
    ok = testExpect(logger, Predictor.shouldBuzz(0.0) == false, "no history means no buzz") && ok;

    Predictor.recordLength(30.0);
    Predictor.recordLength(0.0);
    Predictor.recordLength(-5.0);
    ok = testApprox(logger, Predictor.buzzElapsedSeconds(), 26.0, "invalid laps do not change average") && ok;

    ok = testExpect(logger, Predictor.shouldBuzz(26.0) == true, "valid lap must buzz at 26.0") && ok;
    Predictor.recordLength(0.0);
    ok = testExpect(logger, Predictor.shouldBuzz(27.0) == false, "invalid lap must not clear the buzzed flag") && ok;
    return ok;
}

(:test)
function testPredictorResetClearsHistoryAndRestoresDefaultLead(logger as Test.Logger) as Boolean {
    Predictor.reset();
    Predictor.recordLength(30.0);
    Predictor.recordLength(30.0);
    Predictor.configure(2.0);
    var ok = testExpect(logger, Predictor.shouldBuzz(28.0) == true, "precondition: buzzed before reset");

    Predictor.reset();
    ok = testApprox(logger, Predictor.buzzElapsedSeconds(), -1.0, "reset clears history") && ok;
    ok = testExpect(logger, Predictor.shouldBuzz(0.0) == false, "reset leaves no history to buzz") && ok;

    Predictor.recordLength(30.0);
    Predictor.recordLength(30.0);
    ok = testApprox(logger, Predictor.buzzElapsedSeconds(), 26.0, "reset restores default lead 4s") && ok;
    ok = testExpect(logger, Predictor.shouldBuzz(26.0) == true, "reset clears buzzed flag") && ok;
    return ok;
}

(:test)
function testHrAlerterNullDoesNotCrashOrChangeState(logger as Test.Logger) as Boolean {
    HrAlerter.configure(150, 5);

    var ok = testExpect(logger, HrAlerter.update(null) == false, "null right after configure must be false");
    ok = testExpect(logger, HrAlerter.update(null) == false, "repeated null must stay false") && ok;
    ok = testExpect(logger, HrAlerter.update(151) == true, "null must not disarm: 151 after nulls must fire") && ok;
    ok = testExpect(logger, HrAlerter.update(null) == false, "null after fire must be false") && ok;
    return ok;
}

(:test)
function testHrAlerterPlanCrossingSequence(logger as Test.Logger) as Boolean {
    HrAlerter.configure(150, 5);

    var ok = testExpect(logger, HrAlerter.update(140) == false, "140 below threshold must be false");
    ok = testExpect(logger, HrAlerter.update(151) == true, "151 must fire once") && ok;
    ok = testExpect(logger, HrAlerter.update(160) == false, "160 while disarmed must be false (no continuous buzz)") && ok;
    ok = testExpect(logger, HrAlerter.update(155) == false, "155 while disarmed must be false") && ok;
    ok = testExpect(logger, HrAlerter.update(150) == false, "150 while disarmed must be false") && ok;
    ok = testExpect(logger, HrAlerter.update(145) == false, "145 must not re-arm and must be false") && ok;
    ok = testExpect(logger, HrAlerter.update(144) == false, "144 re-arms silently (false)") && ok;
    ok = testExpect(logger, HrAlerter.update(151) == true, "151 after re-arm must fire again") && ok;
    ok = testExpect(logger, HrAlerter.update(152) == false, "152 immediately after firing must be false") && ok;
    return ok;
}

(:test)
function testHrAlerterAtThresholdDoesNotFire(logger as Test.Logger) as Boolean {
    HrAlerter.configure(150, 5);

    var ok = testExpect(logger, HrAlerter.update(150) == false, "150 exactly at threshold while armed must be false");
    ok = testExpect(logger, HrAlerter.update(151) == true, "151 just above threshold must fire") && ok;
    return ok;
}

(:test)
function testHrAlerterReArmsOnlyStrictlyBelowThresholdMinusHysteresis(logger as Test.Logger) as Boolean {
    HrAlerter.configure(150, 5);
    var ok = testExpect(logger, HrAlerter.update(151) == true, "precondition: 151 fires");

    ok = testExpect(logger, HrAlerter.update(145) == false, "145 equal to threshold - hysteresis must not re-arm") && ok;
    ok = testExpect(logger, HrAlerter.update(150) == false, "after 145 (still disarmed) 150 must be false") && ok;
    ok = testExpect(logger, HrAlerter.update(151) == false, "151 after 145 must not fire again") && ok;

    ok = testExpect(logger, HrAlerter.update(144) == false, "144 strictly below must re-arm silently") && ok;
    ok = testExpect(logger, HrAlerter.update(150) == false, "150 after re-arm must be false") && ok;
    ok = testExpect(logger, HrAlerter.update(151) == true, "151 after re-arm must fire") && ok;
    return ok;
}

(:test)
function testHrAlerterCustomHysteresisBoundary(logger as Test.Logger) as Boolean {
    HrAlerter.configure(150, 10);

    var ok = testExpect(logger, HrAlerter.update(151) == true, "151 fires with hysteresis 10");
    ok = testExpect(logger, HrAlerter.update(141) == false, "141 not below 140 must be false") && ok;
    ok = testExpect(logger, HrAlerter.update(140) == false, "140 equal to threshold - hysteresis must not re-arm") && ok;
    ok = testExpect(logger, HrAlerter.update(139) == false, "139 strictly below must re-arm silently") && ok;
    ok = testExpect(logger, HrAlerter.update(151) == true, "151 after re-arm with hysteresis 10 fires again") && ok;
    return ok;
}

(:test)
function testHrAlerterNullBetweenFireAndReArm(logger as Test.Logger) as Boolean {
    HrAlerter.configure(150, 5);
    var ok = testExpect(logger, HrAlerter.update(151) == true, "151 fires");

    ok = testExpect(logger, HrAlerter.update(null) == false, "null after fire must be false") && ok;
    ok = testExpect(logger, HrAlerter.update(160) == false, "160 after null while disarmed must stay false") && ok;
    ok = testExpect(logger, HrAlerter.update(null) == false, "null while disarmed must be false") && ok;
    ok = testExpect(logger, HrAlerter.update(144) == false, "144 re-arms silently") && ok;
    ok = testExpect(logger, HrAlerter.update(151) == true, "151 after nulls and re-arm fires") && ok;
    return ok;
}

(:test)
function testHrAlerterStartsArmedAboveThreshold(logger as Test.Logger) as Boolean {
    HrAlerter.configure(150, 5);

    var ok = testExpect(logger, HrAlerter.update(160) == true, "160 as first reading must fire (starts armed)");
    ok = testExpect(logger, HrAlerter.update(161) == false, "161 right after must be false") && ok;
    return ok;
}

(:test)
function testHrAlerterConfigureReArms(logger as Test.Logger) as Boolean {
    HrAlerter.configure(150, 5);
    var ok = testExpect(logger, HrAlerter.update(151) == true, "precondition: 151 fires once");
    ok = testExpect(logger, HrAlerter.update(155) == false, "precondition: 155 while disarmed is false") && ok;

    HrAlerter.configure(150, 5);
    ok = testExpect(logger, HrAlerter.update(151) == true, "151 after configure must fire again") && ok;
    return ok;
}

(:test)
function testHrAlerterZeroHysteresis(logger as Test.Logger) as Boolean {
    HrAlerter.configure(150, 0);

    var ok = testExpect(logger, HrAlerter.update(151) == true, "151 fires with zero hysteresis");
    ok = testExpect(logger, HrAlerter.update(151) == false, "second 151 must be false") && ok;
    ok = testExpect(logger, HrAlerter.update(150) == false, "150 does not re-arm (150 < 150 is false)") && ok;
    ok = testExpect(logger, HrAlerter.update(151) == false, "151 after 150 must not fire (still disarmed)") && ok;
    ok = testExpect(logger, HrAlerter.update(149) == false, "149 strictly below 150 re-arms silently") && ok;
    ok = testExpect(logger, HrAlerter.update(151) == true, "151 after re-arm fires") && ok;
    return ok;
}

(:test)
function testHrAlerterNegativeHysteresisClampsToZero(logger as Test.Logger) as Boolean {
    HrAlerter.configure(150, -5);

    var ok = testExpect(logger, HrAlerter.update(151) == true, "151 fires with negative hysteresis");
    ok = testExpect(logger, HrAlerter.update(149) == false, "149 re-arms when negative hysteresis clamps to 0") && ok;
    ok = testExpect(logger, HrAlerter.update(151) == true, "151 after re-arm fires") && ok;
    return ok;
}
