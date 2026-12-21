# Cyclist

Cyclist is a keyboard-driven app switcher for macOS. It shows no thumbnails and no window screenshots. It shows a list of app icons, names, and window titles, and you switch between them with Cmd+Tab.

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/demo-dark.svg">
    <img src="docs/demo-light.svg" width="830" alt="Hold Cmd to open a vertical text list. Every window is its own row, and some rows carry the tag 'other space'. The selection moves to a Safari window in a fullscreen Space. Release Cmd to jump to that Space.">
  </picture>
</p>

## What it does

- Cyclist replaces the native Cmd+Tab switcher with a panel. The panel is a vertical, text-only list in most-recently-used app order. Every window gets its own row (`App - Window title`), so two Safari windows are two rows. Within an app, the rows are in the order in which you last used each window.
- A quick tap of Cmd+Tab returns to the previous window, wherever that window is. The tap also switches between two windows of the same app, and between Spaces or AeroSpace workspaces.
- Windows in other Spaces (native fullscreen included) also get their own rows. If you enable "Live titles from other Spaces" and grant the Screen Recording permission, these rows show the current titles. If not, each row shows the last title that Cyclist saw while that window was visible. When you select one of these rows, Cyclist goes directly to its Space.
- A second shortcut (Cmd+`) switches among the windows of the frontmost app in most-recently-used order. This list includes minimized windows and windows in other Spaces, native fullscreen included. The native window switcher skips those windows. A quick tap switches between the last two windows of the app.
- If a shortcut press finds nothing to switch to, the panel still opens with one line that tells you so (`No windows found for Safari`). When you release the shortcut, the panel closes. If you released the shortcut already, the panel closes by itself after a short time. Without this line, a press with no result looks the same as a press that Cyclist never received.
- Ctrl+Left/Right moves through the native Spaces of the active display in Mission Control order. The active display is the display with the menu bar. This order includes user desktops and fullscreen Spaces. Each step is instant, with no animation. When Cyclist arrives on a desktop that has windows, it focuses the top window. So after a step away from a fullscreen app, a window on the new desktop has focus.
- The Spaces swipe on the trackpad does the same navigation. The swipe uses three or four fingers, as set in System Settings > Trackpad > More Gestures. Cyclist intercepts the gesture before the Dock gets it, and moves one step without the animated transition. The system gesture must stay enabled, because macOS sends the gesture events only while it is enabled. When you disable the "Trackpad swipe navigation" setting, macOS gets the gesture again.
- Each feature is optional. Separate settings disable the app switcher, the window switcher, keyboard Space navigation, and the trackpad swipe. When a shortcut is disabled, macOS gets its key press immediately. So you can use Cyclist as only a Space and workspace navigator, or as only a switcher.

Four settings control which windows and apps the panel shows:

| Setting                         | Applies to                       | Default |
| ------------------------------- | -------------------------------- | ------- |
| "Show minimized windows"        | App switcher and window switcher | On      |
| "Show windows in other Spaces"  | App switcher and window switcher | On      |
| "Show hidden apps" (Cmd+H)      | App switcher                     | On      |
| "Show apps with no open window" | App switcher                     | Off     |

Minimized windows are the windows in the Dock. Cyclist lists running apps with no open window last, below a divider. When you select one of these apps, Cyclist acts like a click on its Dock icon, so the app opens a window again.

## AeroSpace integration

If [AeroSpace](https://github.com/nikitabobko/AeroSpace) is open, Cyclist can include its workspaces in Space navigation. The integration is opt-in. You enable it with the "AeroSpace integration" setting in Settings, or with the `aerospaceIntegration` key. When AeroSpace is not open, AeroSpace is disabled (`aerospace enable off`), or the integration is disabled, Cyclist immediately uses only native behavior.

The workspaces take the place of the desktop that holds them in the Space order. Ctrl+Left/Right then moves through `workspace 1 ... workspace N, fullscreen Spaces` as one sequence. Cyclist sends each workspace step through the AeroSpace socket. When a step goes from a fullscreen Space to the workspaces, it stops on the adjacent workspace in the direction of the step.

Windows in hidden workspaces show in the panel as `workspace N` rows. When you select one of these rows, Cyclist switches to that workspace.

AeroSpace has its own workspace shortcuts, for example Option+1 to Option+9, which you define in AeroSpace. When one of these shortcuts switches to a workspace on the desktop that holds the workspaces, Cyclist moves you to that desktop. So you can also use these shortcuts from a fullscreen Space. AeroSpace still does the workspace switch, and Cyclist only moves you to the correct native Space. The "Follow workspace switches" setting controls this behavior. It is enabled by default and applies only while the integration is enabled.

A hollow workspace is a workspace whose windows are all in native fullscreen. Its windows are on their own fullscreen Spaces, so a visit to the workspace shows an empty desktop. For this reason, Space navigation skips hollow workspaces by default and stops on the fullscreen Space instead. The `showHollowWorkspaces` setting keeps the hollow workspaces in the order.

## Shortcuts

The table that follows shows the four global shortcuts and their default keys. To change a shortcut, click it in Settings and press the new keys. You can also change it with `defaults write`, as the User defaults section shows.

You can use the global shortcuts at all times:

| Keys                | Action                                        |
| ------------------- | --------------------------------------------- |
| Cmd+Tab (quick tap) | Switch to the previous window (any app)       |
| Cmd+Tab (hold Cmd)  | Open the panel (Shift reverses)               |
| Cmd+`               | Switch windows of the frontmost app           |
| Ctrl+Left / Right   | Previous / next workspace or fullscreen Space |
| Trackpad swipe      | Previous / next workspace or fullscreen Space |

While the panel is open (Cmd held):

| Keys            | Action                          |
| --------------- | ------------------------------- |
| Tab / Shift+Tab | Advance / reverse the selection |
| Up/Down, K/J    | Move the selection              |
| Q               | Quit the selected app           |
| W               | Close the selected window       |
| , (Cmd+,)       | Open the Settings window        |
| Esc             | Cancel                          |
| Release Cmd     | Switch to the selected item     |

If rows remain after Quit or Close in the app switcher, the panel stays open. Cyclist removes the affected rows and moves the selection to an adjacent row. If the panel shows apps with no open window and you close the last window of an app, Cyclist moves that app below the divider. This move occurs after the window really closes. In the window switcher, Quit closes the panel, because every row belongs to that app.

## Requirements

- macOS 27.
- The System & App Protection Override permission. In macOS 27.0 to 27.2, the name of this permission is Device Control and Data Access. Cyclist needs it to read window state and for the event tap that catches Cmd+Tab. An event tap is a system hook that gets key presses before apps get them.
- The Screen Recording permission, which is optional and disabled by default. Cyclist uses it only for the titles of windows in other Spaces.

### System & App Protection Override

On macOS 27.3 and later, macOS shows no prompt for this permission. To grant it:

1. Open System Settings > Privacy & Security > System & App Protection Override.
2. Click + in the pane.
3. Add Cyclist.
4. Choose Override System Protections.

If you choose only some apps, the switcher can miss windows of the other apps and fail to switch to them. While the grant is missing or limited, Settings shows a warning and a button that opens the pane.

### Screen Recording

macOS gives the titles of windows in other Spaces only to apps that have the Screen Recording permission. Cyclist keeps a cache of each title that it sees while a window is visible. In normal use, this cache gives the titles for those rows. The permission adds titles only for windows that Cyclist did not see after the Mac started. Cyclist does not request the permission while the "Live titles from other Spaces" setting is disabled.

To grant it:

1. In Settings, enable "Live titles from other Spaces".
2. Click "Open Pane" to open the Screen Recording pane. Settings shows this button while the grant is missing.
3. Click + in the pane.
4. Add Cyclist.

## Install

### Homebrew

```sh
brew install --cask pszypowicz/tap/cyclist
```

Each release build has a Developer ID signature and Apple notarization, so Gatekeeper accepts it as-is. Homebrew does not start the app. After you install or upgrade Cyclist, open it one time.

### Direct download

1. Download `Cyclist.dmg` from the [latest release](https://github.com/pszypowicz/cyclist/releases/latest).
2. Open the file.
3. Drag Cyclist into the Applications folder.

### Build from source

You need Xcode 27 or later.

```sh
scripts/build-app.sh
cp -R build/Cyclist.app /Applications/
open /Applications/Cyclist.app
```

The build script signs the app with your "Developer ID Application" certificate. Releases use the same identity, so the System & App Protection Override grant stays valid after a rebuild and after a release install. If you do not have that certificate, pass `--identity "Apple Development"` or `--identity adhoc` explicitly. A missing identity is a hard error, and the script does not use a weaker identity instead. For the other flags, see `scripts/build-app.sh --help`.

## First launch

On first launch, Cyclist asks for the System & App Protection Override permission. When you grant it, Cyclist starts. On macOS 27.3 and later, macOS shows no prompt. Instead, Cyclist opens its Settings window with the steps to grant the permission.

Cyclist is in the menu bar and has no Dock icon. Its menu has Settings, About, and Quit. When you quit Cyclist, it removes its event taps and the native shortcuts return.

The Settings window has the panel settings, trackpad swipe navigation, and a native Launch at Login setting. Launch at Login registers Cyclist in System Settings > General > Login Items. The menu bar icon is optional (Settings > General). If you hide the icon, hold the panel open and press `,` to open Settings. If you open Cyclist again while it is open, it shows the Settings window. In that window, Cmd+Q quits Cyclist.

## User defaults

Cyclist keeps each setting in the standard user defaults, in the `cz.szypowi.cyclist` domain. The Settings window and `defaults write` change the same values. A change from outside the Settings window, for example from `defaults write`, applies immediately while Cyclist is open:

```sh
defaults write cz.szypowi.cyclist aerospaceIntegration -bool true
defaults write cz.szypowi.cyclist switchAppsShortcut "alt+tab"
```

| Key                        | Type   | Default        |
| -------------------------- | ------ | -------------- |
| `appSwitcher`              | bool   | `true`         |
| `windowSwitcher`           | bool   | `true`         |
| `showHiddenApps`           | bool   | `true`         |
| `showMinimizedWindows`     | bool   | `true`         |
| `showWindowsInOtherSpaces` | bool   | `true`         |
| `showAppsWithNoWindow`     | bool   | `false`        |
| `liveOtherSpaceTitles`     | bool   | `false`        |
| `trackpadSwipe`            | bool   | `true`         |
| `keyboardSpaceNavigation`  | bool   | `true`         |
| `showMenuBarIcon`          | bool   | `true`         |
| `aerospaceIntegration`     | bool   | `false`        |
| `aerospaceFollowWorkspace` | bool   | `true`         |
| `showHollowWorkspaces`     | bool   | `false`        |
| `switcherSize`             | string | `default`      |
| `demoHud`                  | bool   | `false`        |
| `switchAppsShortcut`       | string | `cmd+tab`      |
| `switchWindowsShortcut`    | string | `cmd+backtick` |
| `previousSpaceShortcut`    | string | `ctrl+left`    |
| `nextSpaceShortcut`        | string | `ctrl+right`   |

`switcherSize` sets the size of the panel to one of four presets: `small`, `default`, `large`, or `extraLarge`. Each preset scales text, icons, and spacing together. A larger size is easier to read on a big or high-resolution display. A smaller size shows more windows on the screen. A new value applies the next time the panel opens. For more magnification in all apps, use macOS Zoom (System Settings > Accessibility > Zoom).

`demoHud` is for screen recordings. When it is enabled, Cyclist briefly shows each shortcut press and trackpad swipe that it acts on (`⌃→`, `Swipe →`). These labels show at the bottom of the screen. For Space navigation, a second line shows the transition that the step makes (`workspace 2 → Safari (fullscreen)`). Keystroke visualizers cannot show these inputs, because Cyclist consumes them before other apps get them.

A shortcut string is modifiers and a key, joined with `+`. The modifiers are `cmd`, `alt`, `ctrl`, and `shift`. Key names include `tab`, `backtick`, `left`, `right`, `up`, `down`, `space`, `return`, letters, and digits. A shortcut needs at least one modifier other than shift, because shift is the reverse key.

A string that breaks these rules is a hard error. Cyclist then quits and does not silently use a default instead. This rule applies to a bad write before launch and to a bad write while Cyclist is open.

## Known limitations

- Cyclist consumes the Previous/Next Space shortcuts (Ctrl+Left/Right by default) for Space navigation. If you want these keys to have only the Cyclist meaning, you can disable the equivalent Mission Control shortcuts. You can also disable "Keyboard Space navigation" in Settings. When you quit Cyclist, the native behavior returns. While Mission Control or App Exposé is open, macOS gets these shortcuts and the trackpad swipe, so they keep their native meaning there.
- Cyclist also consumes the Spaces swipe on the trackpad while "Trackpad swipe navigation" is enabled. If you disable that setting, the native animated swipe returns and Cyclist stays open. One swipe is one step. A long swipe does not move across several Spaces.
- While a password field has secure input enabled, macOS does not send keystrokes to event taps. During that time, Cmd+Tab opens the native switcher.
- The window switcher gets its rows for other Spaces from the window-server list. Their titles need the Screen Recording permission or an earlier sighting of the window. The rows for other Spaces in the app switcher have the same limit.
- The AeroSpace integration uses version 1 of the AeroSpace socket protocol. It tracks the workspaces of the monitor that has focus in AeroSpace. If you have several native desktops, Space navigation replaces only the current desktop with the workspaces.
- You can use the panel only with the keyboard. It ignores mouse clicks.
- When you record a new shortcut in Settings, Cyclist captures it through the same event tap that the shortcuts use. So this step also needs the System & App Protection Override grant.

## Acknowledgements

Cyclist uses techniques that other projects developed first:

- For near-instant jumps between Spaces, Cyclist posts the encoding of the synthetic Dock-swipe gesture from the [Space Rabbit](https://github.com/Tahul/space-rabbit) project. These jumps are Ctrl+Left/Right and jumps to a window on another Space. InstantSpaceSwitcher and Spaceman use the same approach. When Cyclist only activates an app, macOS does not change the Space. So Cyclist posts the same gesture that a trackpad sends.
- For window and focus detection, Cyclist uses the methods of [AltTab](https://github.com/lwouis/alt-tab-macos) and [yabai](https://github.com/koekeishiya/yabai) in two ways. First, Cyclist reads focus changes, Space membership, and real-window state from the notification stream and window records of the WindowServer. These reads do not use the Accessibility API. Second, the same projects are the source of the tag/attribute predicate that excludes the companion windows (toolbar, backdrop, and shield windows) of a fullscreen Space.
- The AeroSpace integration connects directly to the socket of [AeroSpace](https://github.com/nikitabobko/AeroSpace).
