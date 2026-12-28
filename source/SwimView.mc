import Toybox.Activity;
import Toybox.ActivityRecording;
import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Timer;
import Toybox.WatchUi;

class SwimView extends WatchUi.View {

    private static const POOL_LENGTH_METERS = 25.0;

    private var _metrics as SwimMetrics;
    private var _session as ActivityRecording.Session or Null;
    private var _timer as Timer.Timer;

    public function initialize() {
        View.initialize();
        _metrics = new SwimMetrics(POOL_LENGTH_METERS, null, null);
        _session = null;
        _timer = new Timer.Timer();
    }

    public function onShow() as Void {
        _timer.start(method(:onTimer), 1000, true);

        if (Toybox has :ActivityRecording) {
            var isRecording = false;
            if (_session != null) {
                isRecording = _session.isRecording();
            }
            if (!isRecording) {
                var sessionName = WatchUi.loadResource(Rez.Strings.ActivityName) as String;
                _session = ActivityRecording.createSession({
                    :name => sessionName,
                    :sport => Activity.SPORT_SWIMMING,
                    :subSport => Activity.SUB_SPORT_LAP_SWIMMING,
                    :poolLength => POOL_LENGTH_METERS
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

        var width = dc.getWidth();
        var height = dc.getHeight();
        var centerX = width / 2;
        var center = Graphics.TEXT_JUSTIFY_CENTER | Graphics.TEXT_JUSTIFY_VCENTER;

        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_BLACK);
        dc.clear();

        // Lap number
        dc.setColor(Graphics.COLOR_LT_GRAY, Graphics.COLOR_TRANSPARENT);
        dc.drawText(centerX, (height * 6) / 100, Graphics.FONT_SMALL, "BAHN", center);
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
        dc.drawText(centerX, (height * 94) / 100, Graphics.FONT_SMALL, "PULS", center);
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
