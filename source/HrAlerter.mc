import Toybox.Lang;

module HrAlerter {

    const DEFAULT_THRESHOLD = 150;
    const DEFAULT_HYSTERESIS = 5;

    var _threshold as Number = DEFAULT_THRESHOLD;
    var _hysteresis as Number = DEFAULT_HYSTERESIS;
    var _armed as Boolean = true;

    //! Set threshold and hysteresis (clamped to >= 0).
    //! Resets state to armed so the next crossing fires.
    public function configure(threshold as Number, hysteresis as Number) as Void {
        _threshold = threshold;
        if (hysteresis < 0) {
            _hysteresis = 0;
        } else {
            _hysteresis = hysteresis;
        }
        _armed = true;
    }

    //! True once on an upward crossing of the threshold. Re-arms only when
    //! hr drops strictly below threshold - hysteresis. Null is ignored.
    public function update(hr as Number or Null) as Boolean {
        if (hr == null) {
            return false;
        }

        if (_armed) {
            if (hr > _threshold) {
                _armed = false;
                return true;
            }
            return false;
        }

        if (hr < _threshold - _hysteresis) {
            _armed = true;
        }
        return false;
    }
}
