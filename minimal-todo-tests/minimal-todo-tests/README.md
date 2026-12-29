# Minimal-Todo UI tests (Robot Framework + Appium)

App under test: https://github.com/avjinder/Minimal-Todo
Test cases: [docs/TEST_CASES.md](docs/TEST_CASES.md)

## Setup
1. Install Python 3.9+, Node.js, Android SDK and a JDK. Set `ANDROID_HOME`.
2. `npm install -g appium` then `appium driver install uiautomator2`
3. `pip install -r requirements.txt`
4. Build the app (`./gradlew assembleDebug`, this old project may need an older JDK)
   and copy the APK to `apk/app-debug.apk`.
5. Start an emulator (API 29 suggested for this old app) and run `appium`.

## Run
    robot -d results tests
    robot -d results -i smoke tests

Override settings with `-v`, for example `-v APP:/path/app.apk -v APP_ID:your.app.id`.
Check the app ID with `aapt dump badging apk/app-debug.apk`.

## Status
The scripts have not been run against the app. Locators marked NOT CONFIRMED in
`resources/locators.resource` must be checked with Appium Inspector first.
Swipe direction, drag behaviour and expected results also need confirming on a first run.
