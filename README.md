# FocusLock

Control autofocus on a Logitech C925e from the macOS Terminal. Let the camera focus on you, then lock it so it stays put when you move or hold something up to the lens.

## Build

On a Mac with Xcode or the Command Line Tools installed, open Terminal in the FocusLock folder and run `make`. This builds the `c925-focus` command using Apple's Foundation and AVFoundation frameworks.

## Lock the focus

1. Open your camera preview and run `./c925-focus on` to enable continuous autofocus.
2. Wait until the image looks sharp, then run `./c925-focus off` to lock the current focus.
3. Run `./c925-focus status` to check the setting. The command prints `off` when focus is locked and `on` when continuous autofocus is enabled.

Run `./c925-focus on` again whenever you want the camera to refocus automatically.

## Camera compatibility

Only the **Logitech C925e** has been tested. FocusLock selects the first external camera whose name contains `C925e`.

Other Logitech webcams may support the same controls. To try another model, change the camera name filter in [the source](c925-focus.m) to match the name macOS reports, then run `make` again. The camera must support the requested focus mode.

## Exit codes

* `0` Success
* `1` No matching camera found
* `2` Invalid command
* `3` Unsupported or unrecognized focus mode
* `4` Camera configuration failed

## License

Released under [the Unlicense](LICENSE). You can use, modify, share or sell FocusLock without attribution.
