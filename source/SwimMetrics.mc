import Toybox.Activity;
import Toybox.Lang;

class SwimMetrics {

    private var _poolLength as Float;
    private var _targetDistanceMeters as Float or Null;
    private var _targetTimeSeconds as Float or Null;
    private var _elapsedTime as Number or Null;
    private var _elapsedDistance as Float or Null;
    private var _heartRate as Number or Null;

    public function initialize(poolLength as Float, targetDistanceMeters as Float or Null, targetTimeSeconds as Float or Null) {
        _poolLength = poolLength;
        _targetDistanceMeters = targetDistanceMeters;
        _targetTimeSeconds = targetTimeSeconds;
        _elapsedTime = null;
        _elapsedDistance = null;
        _heartRate = null;
    }

    //! Refresh the stored Activity.Info snapshot.
    public function update() as Void {
        var info = Activity.getActivityInfo();
        if (info == null) {
            _elapsedTime = null;
            _elapsedDistance = null;
            _heartRate = null;
            return;
        }

        if (info has :elapsedTime) {
            _elapsedTime = info.elapsedTime;
        } else {
            _elapsedTime = null;
        }

        if (info has :elapsedDistance) {
            _elapsedDistance = info.elapsedDistance;
        } else {
            _elapsedDistance = null;
        }

        if (info has :currentHeartRate) {
            _heartRate = info.currentHeartRate;
        } else {
            _heartRate = null;
        }
    }

    //! Current lap number, starting at 1.
    public function getCurrentLength() as Number {
        if ((_poolLength <= 0.0) || (_elapsedDistance == null)) {
            return 1;
        }

        if (_elapsedDistance < 0.0) {
            return 1;
        }

        var length = (_elapsedDistance / _poolLength).toNumber() + 1;
        if (length < 1) {
            return 1;
        }
        return length;
    }

    //! Elapsed time in seconds, 0.0 when no data is available.
    public function getElapsedSeconds() as Float {
        if (_elapsedTime == null) {
            return 0.0;
        }
        return _elapsedTime.toFloat() / 1000.0;
    }

    //! Current heart rate in bpm, null when missing.
    public function getHeartRate() as Number or Null {
        return _heartRate;
    }

    //! Elapsed distance in meters, 0.0 when no data is available.
    public function getDistanceMeters() as Float {
        if (_elapsedDistance == null) {
            return 0.0;
        }
        return _elapsedDistance;
    }

    //! Remaining distance in meters, null when no positive target distance is set.
    public function getRemainingDistanceMeters() as Float or Null {
        if ((_targetDistanceMeters == null) || (_targetDistanceMeters <= 0.0)) {
            return null;
        }

        var elapsed = 0.0;
        if (_elapsedDistance != null) {
            elapsed = _elapsedDistance;
        }

        var remaining = _targetDistanceMeters - elapsed;
        if (remaining < 0.0) {
            return 0.0;
        }
        return remaining;
    }

    //! Remaining time in seconds, null when no positive target time is set.
    public function getRemainingSeconds() as Float or Null {
        if ((_targetTimeSeconds == null) || (_targetTimeSeconds <= 0.0)) {
            return null;
        }

        var remaining = _targetTimeSeconds - getElapsedSeconds();
        if (remaining < 0.0) {
            return 0.0;
        }
        return remaining;
    }
}
