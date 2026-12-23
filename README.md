# Cyclist

Cyclist makes Cmd+Tab switch between windows on macOS. If you have two Safari windows open, each one gets its own row in a text list. You can go straight to either one, even if it is fullscreen in another Space.

It also moves between Spaces without the slide animation, using Ctrl+Left/Right or the trackpad swipe.

Cyclist requires macOS 27 and permission to control other apps, which you grant on [first launch](#first-launch).

```sh
brew install --cask pszypowicz/tap/cyclist
```

Homebrew does not start the app, so open Cyclist after you install or upgrade it. You can also [install it without Homebrew](#install-without-homebrew).

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/demo-dark.svg">
    <img src="docs/demo-light.svg" width="830" alt="Hold Cmd and press Tab to open a vertical text list. Two Safari windows have their own rows, and one of them carries the tag 'other space'. The selection moves to that window, which is in a fullscreen Space. Release Cmd to jump to that Space.">
  </picture>
</p>

## What it does

- Cmd+Tab lists windows instead of apps, with the most recently used app first. A quick tap returns to the previous window.
- Cmd+` does the same for the windows of the frontmost app. It includes minimized windows and windows in other Spaces, which the native shortcut skips.
- Ctrl+Left/Right and the Spaces swipe on the trackpad move one Space at a time, without the animated transition.
- Each of these has its own setting. When you disable one, macOS gets that shortcut or gesture back.

The list shows app icons, names, and window titles, with no thumbnails. If you use AeroSpace, Cyclist can also [include its workspaces](#aerospace-integration).

## Install without Homebrew

1. Download `Cyclist.dmg` from the [latest release](https://github.com/pszypowicz/cyclist/releases/latest).
2. Open the file and drag Cyclist into the Applications folder.
3. Open Cyclist.

Each release build has a Developer ID signature and Apple notarization, so Gatekeeper accepts it as-is. To build the app yourself, see [Build from source](#build-from-source).

## First launch

Cyclist needs the System & App Protection Override permission to read window state and to catch Cmd+Tab before macOS does. The shortcuts start to work when you grant it.

On macOS 27.3 and later, macOS shows no prompt for this permission. Cyclist opens its Settings window instead, and you grant the permission yourself:

1. Open System Settings > Privacy & Security > System & App Protection Override.
2. Click + in the pane and add Cyclist.
3. Choose Override System Protections.

If you choose only some apps, the switcher can miss windows of the other apps and fail to switch to them. While the grant is missing or limited, Settings shows a warning and a button that opens the pane.

On macOS 27.0 to 27.2, the permission is called Device Control and Data Access, and Cyclist asks for it on first launch.

Cyclist is in the menu bar and has no Dock icon. Its menu has Settings, About, and Quit. When you quit Cyclist, the native shortcuts return.

## Shortcuts

These are the default global shortcuts. To change one, click it in Settings and press the new keys.

| Keys                | Action                                      |
| ------------------- | ------------------------------------------- |
| Cmd+Tab (quick tap) | Switch to the previous window (any app)     |
| Cmd+Tab (hold Cmd)  | Open the panel (Shift reverses)             |
| Cmd+`               | Switch windows of the frontmost app         |
| Ctrl+Left / Right   | Previous / next desktop or fullscreen Space |
| Trackpad swipe      | Previous / next desktop or fullscreen Space |

While the panel is open (Cmd held):

| Keys                | Action                                          |
| ------------------- | ----------------------------------------------- |
| Repeat the shortcut | Move to the next row (Shift reverses)           |
| Up/Down, K/J        | Move the selection                              |
| Q                   | Quit the selected app                           |
| W                   | Close the selected window (not in other Spaces) |
| , (Cmd+,)           | Open the Settings window                        |
| Esc                 | Cancel                                          |
| Release Cmd         | Switch to the selected item                     |

## Settings

Open Settings from the menu bar icon. If you hide the icon, open Cyclist again to show the Settings window. Launch at Login is there too.

Four settings control which windows and apps the panel shows:

| Setting                         | Applies to                       | Default |
| ------------------------------- | -------------------------------- | ------- |
| "Show minimized windows"        | App switcher and window switcher | On      |
| "Show windows in other Spaces"  | App switcher and window switcher | On      |
| "Show hidden apps" (Cmd+H)      | App switcher                     | On      |
| "Show apps with no open window" | App switcher                     | Off     |

Minimized windows are the windows in the Dock. Apps with no open window are listed last, below a divider. When you select one, Cyclist acts like a click on its Dock icon, so the app opens a window again.

The [configuration reference](docs/configuration.md) lists every setting with its `defaults write` key and describes the switcher in more detail.

### Screen Recording (optional)

macOS gives the titles of windows in other Spaces only to apps that have the Screen Recording permission. Without it, Cyclist shows the last title that it saw for that window, or only the app name. If you want current titles, enable "Live titles from other Spaces" and [grant the permission](docs/configuration.md#titles-of-windows-in-other-spaces).

The panel never shows screenshots. If you grant this permission and also turn on debug logging, Cyclist samples small areas of the screen after a Space change to find windows that macOS did not draw.

## AeroSpace integration

If [AeroSpace](https://github.com/nikitabobko/AeroSpace) is open, Cyclist can include its workspaces in Space navigation. Ctrl+Left/Right then moves through the workspaces and the fullscreen Spaces as one sequence, and windows in hidden workspaces show in the panel as `workspace N` rows.

The integration is disabled by default. To use it, enable "AeroSpace integration" in Settings. The [AeroSpace guide](docs/aerospace.md) explains the details.

## Known limitations

- While Mission Control or App Exposé is open, macOS gets the Space shortcuts and the trackpad swipe, so they keep their native meaning there.
- The trackpad swipe works only while the system gesture is enabled in System Settings > Trackpad > More Gestures. One swipe is one step, so a long swipe does not move across several Spaces.
- While a password field has secure input enabled, macOS does not send keystrokes to Cyclist. During that time, Cmd+Tab opens the native switcher.
- W does not close a window in another Space. Q does not quit Finder unless the Quit menu item of Finder is enabled.
- You can use the panel only with the keyboard. It ignores mouse clicks.

## Build from source

You need Xcode 27 or later.

```sh
scripts/build-app.sh
cp -R build/Cyclist.app /Applications/
open /Applications/Cyclist.app
```

By default, the script signs the app with a "Developer ID Application" certificate from your keychain. If you do not have one, pass `--identity "Apple Development"` or `--identity adhoc`. A missing identity is a hard error, and the script does not use a weaker identity instead. If you replace a release build with a build that has a different signature, you may need to grant the permissions again. For the other flags, see `scripts/build-app.sh --help`.

## Acknowledgements

Cyclist uses techniques that other projects developed first:

- For near-instant jumps between Spaces, Cyclist posts the encoding of the synthetic Dock-swipe gesture from the [Space Rabbit](https://github.com/Tahul/space-rabbit) project. These jumps are Ctrl+Left/Right and jumps to a window on another Space. InstantSpaceSwitcher and Spaceman use the same approach. When Cyclist only activates an app, macOS does not change the Space. So Cyclist posts the same gesture that a trackpad sends.
- For window and focus detection, Cyclist uses the methods of [AltTab](https://github.com/lwouis/alt-tab-macos) and [yabai](https://github.com/koekeishiya/yabai) in two ways. First, Cyclist reads focus changes, Space membership, and real-window state from the notification stream and window records of the WindowServer. These reads do not use the Accessibility API. Second, the same projects are the source of the tag/attribute predicate that excludes the companion windows (toolbar, backdrop, and shield windows) of a fullscreen Space.
- The AeroSpace integration connects directly to the socket of [AeroSpace](https://github.com/nikitabobko/AeroSpace).
