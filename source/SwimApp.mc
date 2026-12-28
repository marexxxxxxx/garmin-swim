import Toybox.Application;
import Toybox.Lang;
import Toybox.WatchUi;

class SwimApp extends Application.AppBase {

    public function initialize() {
        AppBase.initialize();
    }

    public function getInitialView() as [Views] or [Views, InputDelegates] {
        var setupView = new $.SwimSetupView();
        return [setupView, new $.SwimSetupDelegate(setupView)];
    }

    public function onSettingsChanged() as Void {
        WatchUi.requestUpdate();
    }
}
