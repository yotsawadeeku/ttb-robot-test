"""Gestures and app control using UiAutomator2 'mobile:' commands."""
from appium.webdriver.common.appiumby import AppiumBy
from robot.api.deco import keyword
from robot.libraries.BuiltIn import BuiltIn

ROW_ID = "toDoListItemTextview"


def _driver():
    return BuiltIn().get_library_instance("AppiumLibrary")._current_application()


def _row(title):
    xpath = f"//*[contains(@resource-id,':id/{ROW_ID}') and @text='{title}']"
    return _driver().find_element(AppiumBy.XPATH, xpath)


@keyword
def reset_app(app_id):
    driver = _driver()
    driver.execute_script("mobile: clearApp", {"appId": app_id})
    driver.activate_app(app_id)


@keyword
def restart_app(app_id):
    driver = _driver()
    driver.terminate_app(app_id)
    driver.activate_app(app_id)


@keyword
def swipe_todo_away(title):
    driver = _driver()
    rect = _row(title).rect
    width = driver.get_window_size()["width"]
    driver.execute_script("mobile: swipeGesture", {
        "left": int(width * 0.1), "top": rect["y"],
        "width": int(width * 0.8), "height": rect["height"],
        "direction": "left", "percent": 1.0})


@keyword
def drag_todo_onto(source, target):
    src, dst = _row(source), _row(target).rect
    _driver().execute_script("mobile: dragGesture", {
        "elementId": src.id,
        "endX": dst["x"] + dst["width"] // 2,
        "endY": dst["y"] + dst["height"] // 2})


@keyword
def get_todo_titles():
    rows = _driver().find_elements(AppiumBy.ID, ROW_ID)
    return [r.text for r in sorted(rows, key=lambda r: r.rect["y"])]
