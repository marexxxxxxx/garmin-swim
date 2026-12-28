import Toybox.Application.Properties;
import Toybox.Lang;

module SwimSettings {

    const KEY_POOL_LENGTH = "poolLength";
    const KEY_TARGET_DISTANCE = "targetDistance";
    const KEY_TARGET_TIME_MINUTES = "targetTimeMinutes";
    const KEY_HR_THRESHOLD = "hrThreshold";
    const KEY_HR_HYSTERESIS = "hrHysteresis";
    const KEY_LEAD_SECONDS = "leadSeconds";
    const KEY_VIBRATION_PATTERN = "vibrationPattern";

    const DEFAULT_POOL_LENGTH = 25.0;
    const DEFAULT_HR_THRESHOLD = 150;
    const DEFAULT_HR_HYSTERESIS = 5;
    const DEFAULT_LEAD_SECONDS = 4.0;
    const DEFAULT_VIBRATION_PATTERN = 0;

    const MIN_POOL_LENGTH = 10;
    const MAX_POOL_LENGTH = 100;
    const MIN_HR_THRESHOLD = 60;
    const MAX_HR_THRESHOLD = 220;
    const MIN_HR_HYSTERESIS = 0;
    const MAX_HR_HYSTERESIS = 30;
    const MIN_LEAD_SECONDS = 0;
    const MAX_LEAD_SECONDS = 15;
    const MIN_VIBRATION_PATTERN = 0;
    const MAX_VIBRATION_PATTERN = 2;

    //! Read a numeric property safely, falling back to a default on null or wrong type.
    function readNumber(key as String, defaultValue as Number) as Number {
        var value = Properties.getValue(key);
        if (value instanceof Number) {
            return value as Number;
        }
        if (value instanceof Float) {
            return (value as Float).toNumber();
        }
        return defaultValue;
    }

    //! Pool length in meters (10..100), default 25.0.
    public function getPoolLength() as Float {
        var value = readNumber(KEY_POOL_LENGTH, 25);
        if ((value >= MIN_POOL_LENGTH) && (value <= MAX_POOL_LENGTH)) {
            return value.toFloat();
        }
        return DEFAULT_POOL_LENGTH;
    }

    //! Target distance in meters, null when not set (0 = off).
    public function getTargetDistanceMeters() as Float or Null {
        var value = readNumber(KEY_TARGET_DISTANCE, 0);
        if (value > 0) {
            return value.toFloat();
        }
        return null;
    }

    //! Target time in seconds (minutes property * 60), null when not set (0 = off).
    public function getTargetTimeSeconds() as Float or Null {
        var minutes = readNumber(KEY_TARGET_TIME_MINUTES, 0);
        if (minutes > 0) {
            return minutes.toFloat() * 60.0;
        }
        return null;
    }

    //! Heart rate threshold in bpm (60..220), default 150.
    public function getHrThreshold() as Number {
        var value = readNumber(KEY_HR_THRESHOLD, DEFAULT_HR_THRESHOLD);
        if ((value >= MIN_HR_THRESHOLD) && (value <= MAX_HR_THRESHOLD)) {
            return value;
        }
        return DEFAULT_HR_THRESHOLD;
    }

    //! Heart rate hysteresis in bpm, clamped to 0..30, default 5.
    public function getHrHysteresis() as Number {
        var value = readNumber(KEY_HR_HYSTERESIS, DEFAULT_HR_HYSTERESIS);
        if (value < MIN_HR_HYSTERESIS) {
            return MIN_HR_HYSTERESIS;
        }
        if (value > MAX_HR_HYSTERESIS) {
            return MAX_HR_HYSTERESIS;
        }
        return value;
    }

    //! Lead time before the predicted wall in seconds, clamped to 0..15, default 4.0.
    public function getLeadSeconds() as Float {
        var value = readNumber(KEY_LEAD_SECONDS, 4);
        if (value < MIN_LEAD_SECONDS) {
            return MIN_LEAD_SECONDS.toFloat();
        }
        if (value > MAX_LEAD_SECONDS) {
            return MAX_LEAD_SECONDS.toFloat();
        }
        return value.toFloat();
    }

    //! Pre-wall vibration pattern (0 = short, 1 = double, 2 = long), default 0.
    public function getVibrationPattern() as Number {
        var value = readNumber(KEY_VIBRATION_PATTERN, DEFAULT_VIBRATION_PATTERN);
        if ((value >= MIN_VIBRATION_PATTERN) && (value <= MAX_VIBRATION_PATTERN)) {
            return value;
        }
        return DEFAULT_VIBRATION_PATTERN;
    }

    public function setPoolLength(value as Float) as Void {
        Properties.setValue(KEY_POOL_LENGTH, value.toNumber());
    }

    public function setTargetDistance(value as Number) as Void {
        Properties.setValue(KEY_TARGET_DISTANCE, value);
    }

    public function setTargetTimeMinutes(value as Number) as Void {
        Properties.setValue(KEY_TARGET_TIME_MINUTES, value);
    }

    public function setHrThreshold(value as Number) as Void {
        Properties.setValue(KEY_HR_THRESHOLD, value);
    }

    public function setHrHysteresis(value as Number) as Void {
        Properties.setValue(KEY_HR_HYSTERESIS, value);
    }

    public function setLeadSeconds(value as Number) as Void {
        Properties.setValue(KEY_LEAD_SECONDS, value);
    }

    public function setVibrationPattern(value as Number) as Void {
        Properties.setValue(KEY_VIBRATION_PATTERN, value);
    }
}
