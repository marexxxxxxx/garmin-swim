import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

class SwimSetupView extends WatchUi.View {

    private static const PAGE_START = 0;
    private static const PAGE_POOL = 1;
    private static const PAGE_TARGET_DISTANCE = 2;
    private static const PAGE_TARGET_TIME = 3;
    private static const PAGE_HR_THRESHOLD = 4;
    private static const PAGE_HR_HYSTERESIS = 5;
    private static const PAGE_LEAD = 6;
    private static const PAGE_VIBRATION = 7;
    private static const PAGE_DONE = 8;
    private static const PAGE_COUNT = 9;

    private var _page as Number;

    public function initialize() {
        View.initialize();
        _page = PAGE_START;
    }

    public function getPage() as Number {
        return _page;
    }

    public function isDonePage() as Boolean {
        return _page == PAGE_DONE;
    }

    public function nextPage() as Void {
        _page = (_page + 1) % PAGE_COUNT;
    }

    public function goToStart() as Void {
        _page = PAGE_START;
    }

    //! Cycle the current setting to the next allowed value and persist it.
    public function cycleSetting() as Void {
        if (_page == PAGE_START) {
            return;
        }

        var values = getCycleValues(_page);
        var current = getCurrentValue(_page);
        var next = values[0];
        for (var i = 0; i < values.size(); i++) {
            if (values[i] > current) {
                next = values[i];
                break;
            }
        }
        applyValue(_page, next);
    }

    private function getCycleValues(page as Number) as Array<Number> {
        if (page == PAGE_POOL) {
            return [25, 50] as Array<Number>;
        }
        if (page == PAGE_TARGET_DISTANCE) {
            return [0, 250, 500, 750, 1000, 1500, 2000, 3000, 5000] as Array<Number>;
        }
        if (page == PAGE_TARGET_TIME) {
            return [0, 5, 10, 15, 20, 30, 45, 60, 90] as Array<Number>;
        }
        if (page == PAGE_HR_THRESHOLD) {
            return [100, 110, 120, 130, 140, 150, 160, 170, 180, 190, 200] as Array<Number>;
        }
        if (page == PAGE_HR_HYSTERESIS) {
            return [0, 3, 5, 8, 10, 15] as Array<Number>;
        }
        if (page == PAGE_LEAD) {
            return [0, 2, 3, 4, 5, 6, 8, 10] as Array<Number>;
        }
        if (page == PAGE_VIBRATION) {
            return [0, 1, 2] as Array<Number>;
        }
        return [] as Array<Number>;
    }

    private function getCurrentValue(page as Number) as Number {
        if (page == PAGE_POOL) {
            var poolLength = SwimSettings.getPoolLength();
            return poolLength.toNumber();
        }
        if (page == PAGE_TARGET_DISTANCE) {
            var distance = SwimSettings.getTargetDistanceMeters();
            if (distance == null) {
                return 0;
            }
            return distance.toNumber();
        }
        if (page == PAGE_TARGET_TIME) {
            var seconds = SwimSettings.getTargetTimeSeconds();
            if (seconds == null) {
                return 0;
            }
            return (seconds / 60.0).toNumber();
        }
        if (page == PAGE_HR_THRESHOLD) {
            return SwimSettings.getHrThreshold();
        }
        if (page == PAGE_HR_HYSTERESIS) {
            return SwimSettings.getHrHysteresis();
        }
        if (page == PAGE_LEAD) {
            var lead = SwimSettings.getLeadSeconds();
            return lead.toNumber();
        }
        if (page == PAGE_VIBRATION) {
            return SwimSettings.getVibrationPattern();
        }
        return 0;
    }

    private function applyValue(page as Number, value as Number) as Void {
        if (page == PAGE_POOL) {
            SwimSettings.setPoolLength(value.toFloat());
        } else if (page == PAGE_TARGET_DISTANCE) {
            SwimSettings.setTargetDistance(value);
        } else if (page == PAGE_TARGET_TIME) {
            SwimSettings.setTargetTimeMinutes(value);
        } else if (page == PAGE_HR_THRESHOLD) {
            SwimSettings.setHrThreshold(value);
        } else if (page == PAGE_HR_HYSTERESIS) {
            SwimSettings.setHrHysteresis(value);
        } else if (page == PAGE_LEAD) {
            SwimSettings.setLeadSeconds(value);
        } else if (page == PAGE_VIBRATION) {
            SwimSettings.setVibrationPattern(value);
        }
    }

    private function getSettingName(page as Number) as String {
        if (page == PAGE_POOL) {
            return WatchUi.loadResource(Rez.Strings.SettingPool) as String;
        }
        if (page == PAGE_TARGET_DISTANCE) {
            return WatchUi.loadResource(Rez.Strings.SettingTargetDistance) as String;
        }
        if (page == PAGE_TARGET_TIME) {
            return WatchUi.loadResource(Rez.Strings.SettingTargetTime) as String;
        }
        if (page == PAGE_HR_THRESHOLD) {
            return WatchUi.loadResource(Rez.Strings.SettingHrThreshold) as String;
        }
        if (page == PAGE_HR_HYSTERESIS) {
            return WatchUi.loadResource(Rez.Strings.SettingHrHysteresis) as String;
        }
        if (page == PAGE_LEAD) {
            return WatchUi.loadResource(Rez.Strings.SettingLead) as String;
        }
        if (page == PAGE_VIBRATION) {
            return WatchUi.loadResource(Rez.Strings.SettingVibration) as String;
        }
        return "";
    }

    private function getValueText(page as Number) as String {
        var value = getCurrentValue(page);
        if (page == PAGE_POOL) {
            return value.toString() + " m";
        }
        if (page == PAGE_TARGET_DISTANCE) {
            if (value == 0) {
                return WatchUi.loadResource(Rez.Strings.Off) as String;
            }
            return value.toString() + " m";
        }
        if (page == PAGE_TARGET_TIME) {
            if (value == 0) {
                return WatchUi.loadResource(Rez.Strings.Off) as String;
            }
            return value.toString() + " min";
        }
        if ((page == PAGE_HR_THRESHOLD) || (page == PAGE_HR_HYSTERESIS)) {
            return value.toString() + " bpm";
        }
        if (page == PAGE_LEAD) {
            return value.toString() + " s";
        }
        if (page == PAGE_VIBRATION) {
            if (value == 1) {
                return WatchUi.loadResource(Rez.Strings.VibeDouble) as String;
            }
            if (value == 2) {
                return WatchUi.loadResource(Rez.Strings.VibeLong) as String;
            }
            return WatchUi.loadResource(Rez.Strings.VibeShort) as String;
        }
        return "";
    }

    public function onUpdate(dc as Dc) as Void {
        View.onUpdate(dc);

        var width = dc.getWidth();
        var height = dc.getHeight();
        var centerX = width / 2;
        var center = Graphics.TEXT_JUSTIFY_CENTER | Graphics.TEXT_JUSTIFY_VCENTER;

        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_BLACK);
        dc.clear();

        if (_page == PAGE_START) {
            dc.setColor(Graphics.COLOR_LT_GRAY, Graphics.COLOR_TRANSPARENT);
            dc.drawText(centerX, (height * 8) / 100, Graphics.FONT_XTINY, WatchUi.loadResource(Rez.Strings.SetupTopStart) as String, center);
            dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
            dc.drawText(centerX, (height * 28) / 100, Graphics.FONT_MEDIUM, WatchUi.loadResource(Rez.Strings.AppName) as String, center);
            dc.setColor(Graphics.COLOR_GREEN, Graphics.COLOR_TRANSPARENT);
            dc.drawText(centerX, (height * 54) / 100, Graphics.FONT_LARGE, WatchUi.loadResource(Rez.Strings.SetupStart) as String, center);
            dc.setColor(Graphics.COLOR_LT_GRAY, Graphics.COLOR_TRANSPARENT);
            dc.drawText(centerX, (height * 92) / 100, Graphics.FONT_XTINY, WatchUi.loadResource(Rez.Strings.SetupBottomSettings) as String, center);
            return;
        }

        if (_page == PAGE_DONE) {
            dc.setColor(Graphics.COLOR_LT_GRAY, Graphics.COLOR_TRANSPARENT);
            dc.drawText(centerX, (height * 8) / 100, Graphics.FONT_XTINY, WatchUi.loadResource(Rez.Strings.SetupTopBack) as String, center);
            dc.setColor(Graphics.COLOR_GREEN, Graphics.COLOR_TRANSPARENT);
            dc.drawText(centerX, (height * 50) / 100, Graphics.FONT_LARGE, WatchUi.loadResource(Rez.Strings.SetupDone) as String, center);
            dc.setColor(Graphics.COLOR_LT_GRAY, Graphics.COLOR_TRANSPARENT);
            dc.drawText(centerX, (height * 92) / 100, Graphics.FONT_XTINY, WatchUi.loadResource(Rez.Strings.SetupBottomExit) as String, center);
            return;
        }

        var totalSettings = PAGE_DONE - 1;
        var header = (WatchUi.loadResource(Rez.Strings.SettingPageLabel) as String) + " " + _page.toString() + "/" + totalSettings.toString();

        dc.setColor(Graphics.COLOR_LT_GRAY, Graphics.COLOR_TRANSPARENT);
        dc.drawText(centerX, (height * 8) / 100, Graphics.FONT_XTINY, WatchUi.loadResource(Rez.Strings.SetupTopChange) as String, center);
        dc.drawText(centerX, (height * 22) / 100, Graphics.FONT_XTINY, header, center);

        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(centerX, (height * 38) / 100, Graphics.FONT_MEDIUM, getSettingName(_page), center);

        dc.setColor(Graphics.COLOR_YELLOW, Graphics.COLOR_TRANSPARENT);
        dc.drawText(centerX, (height * 58) / 100, Graphics.FONT_LARGE, getValueText(_page), center);

        dc.setColor(Graphics.COLOR_LT_GRAY, Graphics.COLOR_TRANSPARENT);
        dc.drawText(centerX, (height * 92) / 100, Graphics.FONT_XTINY, WatchUi.loadResource(Rez.Strings.SetupBottomNext) as String, center);
    }
}
