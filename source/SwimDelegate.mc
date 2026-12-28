import Toybox.Lang;
import Toybox.WatchUi;

class SwimDelegate extends WatchUi.BehaviorDelegate {

    public function initialize() {
        BehaviorDelegate.initialize();
    }
}

class SwimSetupDelegate extends WatchUi.BehaviorDelegate {

    private var _view as SwimSetupView;

    public function initialize(view as SwimSetupView) {
        BehaviorDelegate.initialize();
        _view = view;
    }

    //! Top button: start the swim on page 0, back to start on the done page, otherwise cycle the current setting.
    public function onSelect() as Boolean {
        if (_view.getPage() == 0) {
            WatchUi.pushView(new SwimView(), new SwimDelegate(), WatchUi.SLIDE_LEFT);
            return true;
        }
        if (_view.isDonePage()) {
            _view.goToStart();
            WatchUi.requestUpdate();
            return true;
        }
        _view.cycleSetting();
        WatchUi.requestUpdate();
        return true;
    }

    //! Bottom button: open/advance the settings pages, allow the default exit only on the done page.
    public function onBack() as Boolean {
        if (_view.isDonePage()) {
            return false;
        }
        _view.nextPage();
        WatchUi.requestUpdate();
        return true;
    }
}
