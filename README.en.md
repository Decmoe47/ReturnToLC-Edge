# DriftLC

[简体中文](README.md) | English

An unofficial LiveContainer tweak based on Shigz007’s [ReturnToLC Edge](https://github.com/Shigz007/ReturnToLC-Edge), distributed under [AGPL-3.0](LICENSE). Upstream has only prereleases. This fork starts at 7248f83, the v0.5.0 preview plus documentation updates. **v1.0.0-beta.1 has not been tested on a physical device.**

The aim is a quieter edge button during playback without adding a floating window that could interfere with cilicili’s full-screen status bar. DriftLC retains upstream window selection, stacking and hit recovery. It adds no orientation or status bar hooks and leaves the guest SDK settings alone. Design references include [LCFloatingMenu](https://github.com/dompling/LC-SS-widget-export/tree/main/LCFloatingMenu) and [ScreenshotPreventing-iOS](https://github.com/yoxisem544/ScreenshotPreventing-iOS).

## Install

1. Save **DriftLC.dylib** from the [prerelease](https://github.com/Decmoe47/ReturnToLC-Edge/releases/tag/v1.0.0-beta.1) to Files. Check SHA256SUMS.txt if desired. Remove any previous version and the original tweak first.
2. Enable TweakLoader. In LiveContainer open Tweaks → + → New Folder. Inside the folder choose + → Import Tweak and select the library.
3. Assign this folder under Tweak Folder for one guest, quit the guest fully and relaunch. Clear the assignment and relaunch to disable.

## Use

The button starts on the right at 60% of the docking range. Tap to return (a 0.32 s delay allows a second tap), hold for 0.35 s and drag or flick to dock. Double tap for settings and live active/idle previews. Confirming reset restores both position and appearance for this guest.

| Control | Range | Default |
| --- | --- | --- |
| Size | 65–165% | 100% (9 × 58 pt) |
| Active opacity | 10–100% | 100% |
| Idle opacity | 0–100% | 32% |
| Delay | 0.5–30 s | 3 s |

Touching the guest window wakes the button. The countdown starts after the last finger lifts and pauses during dragging, settings and suspension. Fading replaces upstream idle sliding. Even at 0% the docking area still accepts gestures over at least 32 × 76 pt. VoiceOver, Switch Control, Reduce Transparency or increased contrast can suppress fading. Preferences use a separate prefix and guest ID, falling back to the main bundle ID. Guests sharing both identifier and defaults domain may share settings.

## Hide button in screenshots (experimental)

On by default. Double tap to disable immediately. This experimental feature uses an unofficial iOS secure rendering mechanism. It may fail depending on the OS version, host app or LiveContainer environment, and may affect Liquid Glass. Turn it off if you notice problems.

Only the pill sits inside a non-editable secure text field canvas. Settings and previews remain capturable. A missing or unsuitable canvas triggers normal rendering and a warning. Finding a canvas cannot verify exclusion. A screenshot samples one frame and a recording samples continuously. Both depend on system capture behavior, with no separate recording detector. Do not rely on this for privacy.

If the pill is captured, glass looks wrong, or frames have black patches or missing content, double tap at the dock and disable protection. Compare the same scene again. If controls are inaccessible remove the tweak and reopen the guest. Include OS, LiveContainer and app versions and reproduction steps in reports.

## Build and test

Use Xcode with iOS SDK 26+ on macOS and run `bash build.sh`. It runs C tests and verifies an ad-hoc signed arm64 iOS library targeting iOS 15+. Actions also builds a diagnostic variant without upstream UIWindow hit recovery (RTLC_WINDOW_FALLBACK=0).

**All device checks are pending** in LiveContainer on iOS 26 and 27.

- Check single return, double tap without returning, hold, drag, docking, 180° rotation, saved position, two isolated guests and confirmed reset.
- Compare both previews and actual opacity, including 0% idle hit testing, host scrolling, multitouch, suspension, resume and window changes.
- Test navigation, tabs, modal transitions and covered button recovery. Enter and leave landscape full-screen cilicili playback and check the clock, title and status bar.
- Close settings and compare screenshots and recordings with protection on and off over light and dark backgrounds. Check the pill, host pixels, glass, keyboard and touches. Force a canvas lookup miss in a debug build to check fallback.
