import Toybox.Activity;
import Toybox.ActivityRecording;
import Toybox.Attention;
import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Timer;
import Toybox.WatchUi;

class SwimView extends WatchUi.View {

    private static const DEFAULT_POOL_LENGTH_METERS = 25.0;

    private var _poolLength as Float;
    private var _metrics as SwimMetrics;
    private var _session as ActivityRecording.Session or Null;
    private var _timer as Timer.Timer;
    private var _lastLength as Number;
    private var _lapStartElapsed as Float;
    private var _lapInitialized as Boolean;
    private var _vibrationPattern as Number;

    public function initialize() {
        View.initialize();
        _poolLength = DEFAULT_POOL_LENGTH_METERS;
        _metrics = new SwimMetrics(_poolLength, null, null);
        _session = null;
        _timer = new Timer.Timer();
        _lastLength = 0;
        _lapStartElapsed = 0.0;
        _lapInitialized = false;
        _vibrationPattern = 0;
    }

    public function onShow() as Void {
        _timer.start(method(:onTimer), 1000, true);

        if (Toybox has :ActivityRecording) {
            var isRecording = false;
            if (_session != null) {
                isRecording = _session.isRecording();
            }
            if (!isRecording) {
                _poolLength = SwimSettings.getPoolLength();
                _metrics = new SwimMetrics(_poolLength, SwimSettings.getTargetDistanceMeters(), SwimSettings.getTargetTimeSeconds());
                Predictor.reset();
                Predictor.configure(SwimSettings.getLeadSeconds());
                HrAlerter.configure(SwimSettings.getHrThreshold(), SwimSettings.getHrHysteresis());
                _vibrationPattern = SwimSettings.getVibrationPattern();
                _lastLength = 0;
                _lapStartElapsed = 0.0;
                _lapInitialized = false;

                var sessionName = WatchUi.loadResource(Rez.Strings.ActivityName) as String;
                _session = ActivityRecording.createSession({
                    :name => sessionName,
                    :sport => Activity.SPORT_SWIMMING,
                    :subSport => Activity.SUB_SPORT_LAP_SWIMMING,
                    :poolLength => _poolLength
                });
                if (_session != null) {
                    _session.start();
                }
            }
        }
    }

    public function onHide() as Void {
        _timer.stop();

        if (Toybox has :ActivityRecording) {
            if (_session != null) {
                if (_session.isRecording()) {
                    _session.stop();
                    _session.save();
                }
                _session = null;
            }
        }
    }

    public function onTimer() as Void {
        WatchUi.requestUpdate();
    }

    public function onUpdate(dc as Dc) as Void {
        View.onUpdate(dc);
        _metrics.update();
        if (HrAlerter.update(_metrics.getHeartRate())) {
            vibrateHr();
        }
        updatePredictor();

        var width = dc.getWidth();
        var height = dc.getHeight();
        var centerX = width / 2;
        var center = Graphics.TEXT_JUSTIFY_CENTER | Graphics.TEXT_JUSTIFY_VCENTER;

        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_BLACK);
        dc.clear();

        // Lap number
        dc.setColor(Graphics.COLOR_LT_GRAY, Graphics.COLOR_TRANSPARENT);
        dc.drawText(centerX, (height * 6) / 100, Graphics.FONT_SMALL, WatchUi.loadResource(Rez.Strings.LapLabel) as String, center);
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(centerX, (height * 22) / 100, Graphics.FONT_NUMBER_HOT, _metrics.getCurrentLength().toString(), center);

        // Elapsed time
        dc.setColor(Graphics.COLOR_YELLOW, Graphics.COLOR_TRANSPARENT);
        dc.drawText(centerX, (height * 46) / 100, Graphics.FONT_LARGE, formatTime(_metrics.getElapsedSeconds()), center);

        // Remaining distance / time
        dc.setColor(Graphics.COLOR_GREEN, Graphics.COLOR_TRANSPARENT);
        dc.drawText(centerX, (height * 63) / 100, Graphics.FONT_MEDIUM, formatRemaining(), center);

        // Heart rate
        dc.setColor(Graphics.COLOR_ORANGE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(centerX, (height * 80) / 100, Graphics.FONT_LARGE, formatHeartRate(), center);
        dc.setColor(Graphics.COLOR_LT_GRAY, Graphics.COLOR_TRANSPARENT);
        dc.drawText(centerX, (height * 94) / 100, Graphics.FONT_SMALL, WatchUi.loadResource(Rez.Strings.HeartRateLabel) as String, center);
    }

    private function updatePredictor() as Void {
        var currentLength = _metrics.getCurrentLength();
        var elapsed = _metrics.getElapsedSeconds();

        if (!_lapInitialized) {
            _lastLength = currentLength;
            _lapStartElapsed = elapsed;
            _lapInitialized = true;
        } else if (currentLength > _lastLength) {
            var delta = currentLength - _lastLength;
            var lapDuration = (elapsed - _lapStartElapsed) / delta.toFloat();
            if (lapDuration > 0.0) {
                for (var i = 0; i < delta; i++) {
                    Predictor.recordLength(lapDuration);
                }
            }
            _lapStartElapsed = elapsed;
            _lastLength = currentLength;
        }

        var currentLapElapsed = elapsed - _lapStartElapsed;
        if (currentLapElapsed < 0.0) {
            currentLapElapsed = 0.0;
        }
        if (Predictor.shouldBuzz(currentLapElapsed)) {
            vibrate();
        }
    }

    private function vibrate() as Void {
        if (Toybox has :Attention) {
            if (Attention has :vibrate) {
                var profiles = [new Attention.VibeProfile(60, 200)] as Array<Attention.VibeProfile>;
                if (_vibrationPattern == 1) {
                    profiles = [
                        new Attention.VibeProfile(60, 150),
                        new Attention.VibeProfile(0, 100),
                        new Attention.VibeProfile(60, 150)
                    ] as Array<Attention.VibeProfile>;
                } else if (_vibrationPattern == 2) {
                    profiles = [new Attention.VibeProfile(60, 500)] as Array<Attention.VibeProfile>;
                }
                Attention.vibrate(profiles);
            }
        }
    }

    private function vibrateHr() as Void {
        if (Toybox has :Attention) {
            if (Attention has :vibrate) {
                var profiles = [
                    new Attention.VibeProfile(70, 150),
                    new Attention.VibeProfile(0, 100),
                    new Attention.VibeProfile(70, 150),
                    new Attention.VibeProfile(0, 100),
                    new Attention.VibeProfile(70, 150)
                ] as Array<Attention.VibeProfile>;
                Attention.vibrate(profiles);
            }
        }
    }

    private function formatTime(totalSeconds as Float) as String {
        var total = totalSeconds.toNumber();
        if (total < 0) {
            total = 0;
        }

        var hours = total / 3600;
        var minutes = (total % 3600) / 60;
        var seconds = total % 60;

        if (hours > 0) {
            return hours.toString() + ":" + minutes.format("%02d") + ":" + seconds.format("%02d");
        }
        return minutes.toString() + ":" + seconds.format("%02d");
    }

    private function formatRemaining() as String {
        var remainingDistance = _metrics.getRemainingDistanceMeters();
        var remainingSeconds = _metrics.getRemainingSeconds();

        if ((remainingDistance == null) && (remainingSeconds == null)) {
            return "—";
        }

        var text = "";
        if (remainingDistance != null) {
            text = remainingDistance.toNumber().toString() + " m";
        }
        if (remainingSeconds != null) {
            var timeText = formatTime(remainingSeconds);
            if (text.length() > 0) {
                text = text + "  " + timeText;
            } else {
                text = timeText;
            }
        }
        return text;
    }

    private function formatHeartRate() as String {
        var heartRate = _metrics.getHeartRate();
        if (heartRate == null) {
            return "—";
        }
        return heartRate.toString();
    }
}
