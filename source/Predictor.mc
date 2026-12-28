import Toybox.Lang;

module Predictor {

    const MAX_WINDOW = 5;
    const DEFAULT_LEAD_SECONDS = 4.0;

    var _leadSeconds as Float = DEFAULT_LEAD_SECONDS;
    var _lengths as Array<Float> = [] as Array<Float>;
    var _buzzed as Boolean = false;

    //! Set the lead time before the predicted wall, clamped to >= 0.
    //! Keeps recorded history and the buzzed flag.
    public function configure(leadSeconds as Float) as Void {
        if (leadSeconds < 0.0) {
            _leadSeconds = 0.0;
        } else {
            _leadSeconds = leadSeconds;
        }
    }

    //! Clear history and buzzed flag, restore default lead time.
    public function reset() as Void {
        _leadSeconds = DEFAULT_LEAD_SECONDS;
        _lengths = [] as Array<Float>;
        _buzzed = false;
    }

    //! Record a completed lap duration. Invalid (non-positive) values are ignored
    //! completely. Valid laps clear the once-per-lap buzzed flag.
    public function recordLength(seconds as Float) as Void {
        if (seconds <= 0.0) {
            return;
        }

        if (_lengths.size() >= MAX_WINDOW) {
            _lengths = _lengths.slice(1, _lengths.size()) as Array<Float>;
        }
        _lengths.add(seconds);
        _buzzed = false;
    }

    //! Elapsed time within the lap at which to vibrate, or -1.0 without history.
    public function buzzElapsedSeconds() as Float {
        var count = _lengths.size();
        if (count == 0) {
            return -1.0;
        }

        var sum = 0.0;
        for (var i = 0; i < count; i++) {
            sum += _lengths[i];
        }
        var average = sum / count.toFloat();
        var buzzAt = average - _leadSeconds;
        if (buzzAt < 0.0) {
            return 0.0;
        }
        return buzzAt;
    }

    //! True once per lap when elapsed reaches the predicted buzz time.
    public function shouldBuzz(elapsed as Float) as Boolean {
        if (_buzzed || (_lengths.size() == 0)) {
            return false;
        }

        if (elapsed >= buzzElapsedSeconds()) {
            _buzzed = true;
            return true;
        }
        return false;
    }
}
