# Cyclist

A keyboard-driven app switcher for macOS. It shows no thumbnails and no window screenshots. It shows a list of app icons, names, and window titles, and you switch between them with Cmd+Tab.

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/demo-dark.svg">
    <img src="docs/demo-light.svg" width="830" alt="Hold Cmd to open a vertical text list. Every window is its own row, and some rows carry the tag 'other space'. The selection moves to a Safari window in a fullscreen Space. Release Cmd to jump to that Space.">
  </picture>
</p>

## What it does

- Replaces the native Cmd+Tab switcher with a vertical, text-only list in most-recently-used app order. Every window gets its own row (`App - Window title`), so two Safari windows are two entries. Within an app, the rows follow the order in which you last used each window.
- A quick Cmd+Tab tap returns to the previous window, wherever it lives. This also works between two windows of the same app and across Spaces or workspaces.
- Windows in other Spaces (including native fullscreen) get their own rows too. With Screen Recording permission, their titles are live. Without it, each row shows the last title Cyclist saw while that window was visible. A selected row jumps straight to its Space.
- A separate binding (Cmd+`) switches among the windows of the frontmost app in most-recently-used order. The list includes minimized windows and windows in other Spaces, native fullscreen included. The native window switcher skips those windows. A quick tap bounces between the last two windows of the app.
- A press that finds nothing to cycle still opens the panel, with one line that says so (`No windows found for Safari`). When you release the binding, the panel closes. If the binding was already up, the panel closes on its own shortly after. Without this line, a press that found nothing looks exactly like a hotkey that never registered.
- Ctrl+Left/Right walks the native Spaces of the active display in Mission Control order. The active display is the one with the menu bar. The walk includes user desktops and fullscreen Spaces, and each step is instant, with no animation. Arrival on a desktop focuses its top window, so a step away from a fullscreen app always lands somewhere concrete.
- The trackpad's Spaces swipe (three or four fingers, per System Settings > Trackpad > More Gestures) drives the same navigation. Cyclist intercepts the gesture before the Dock sees it and steps instantly instead of playing the animated transition. The system gesture must stay **enabled**, because it makes macOS emit the gesture events at all. A Settings toggle ("Trackpad swipe navigation") hands the gesture back to macOS at any time.
- With [AeroSpace](https://github.com/nikitabobko/AeroSpace) running, its workspaces join the Ctrl+Left/Right ring in place of the desktop that hosts them. Ctrl+Left/Right then walks `workspace 1 ... workspace N, fullscreen Spaces` as one ring. Workspace steps go over the AeroSpace socket. A step from a fullscreen Space lands on the ring-adjacent workspace. Windows parked in hidden workspaces appear in the switcher as `workspace N` rows, and a selected row switches there. A workspace whose windows all went native-fullscreen is hollow. Its windows display on their own Spaces, and a visit to it shows a bare desktop. So the ring skips it by default, and the fullscreen Space itself is the stop. The `showHollowWorkspaces` setting restores those stops. The integration is opt-in (Settings > AeroSpace, or the `aerospaceIntegration` default). Everything falls back to plain native behavior the moment AeroSpace is absent or disabled.
- Every piece is optional. Independent Settings toggles turn off the app switcher, the window switcher, keyboard Space navigation, and the trackpad swipe. A disabled binding passes through to macOS immediately. So Cyclist can run as only a Spaces/workspace navigator, or only as a switcher.
- Independent settings control what shows up. Two of them govern which windows are eligible in **both** the app switcher and the window switcher:
  - include **minimized** windows (the ones parked in the Dock)
  - include windows in **other Spaces** (including native fullscreen)
- Two more apply to the **app switcher** only:
  - include **hidden** apps (Cmd+H)
  - include running apps with **no windows** at all (off by default). They are listed last, below a divider. A selected one acts like a click on its Dock icon, so the app reopens a window.

## Keybindings

The four global shortcuts below are the defaults. To rebind one, click the shortcut in Settings and press the new keys. You can also use `defaults write` (see the table of user defaults below).

Global shortcuts work at any time:

| Keys                | Action                                        |
| ------------------- | --------------------------------------------- |
| Cmd+Tab (quick tap) | Switch to the previous window (any app)       |
| Cmd+Tab (hold Cmd)  | Open the switcher list (Shift reverses)       |
| Cmd+`               | Switch windows of the frontmost app           |
| Ctrl+Left / Right   | Previous / next workspace or fullscreen Space |
| Trackpad swipe      | Previous / next workspace or fullscreen Space |

While the switcher is open (Cmd held):

| Keys            | Action                          |
| --------------- | ------------------------------- |
| Tab / Shift+Tab | Advance / reverse the selection |
| Up/Down, K/J    | Move the selection              |
| Q               | Quit the selected app           |
| W               | Close the selected window       |
| , (Cmd+,)       | Open the Settings window        |
| Esc             | Cancel                          |
| Release Cmd     | Switch to the selected item     |

In the app switcher, Quit and Close keep the list open: the affected rows leave and the selection moves to a neighbor. With apps that have no windows shown, closing an app's last window moves the app below the divider once the window is actually gone. In the window switcher, quitting the app ends the session (every row belonged to it).

## Requirements

- macOS 27
- **System & App Protection Override** permission, in System Settings > Privacy & Security > System & App Protection Override. In macOS 27.0 to 27.2 its name is Device Control and Data Access. Cyclist needs it for the global Cmd+Tab hook and to read window state. On macOS 27.3 and later, macOS shows no prompt for it. Click + in the pane, add Cyclist, and choose Override System Protections. If you choose only some apps, the switcher can miss windows of the other apps and fail to switch to them. While the grant is missing or limited, Settings shows a warning and a button that opens the pane.
- **Screen Recording** permission, optional and off by default. macOS puts the titles of windows in other Spaces behind it. Cyclist caches each title it sees while a window is visible, so day to day the cache covers those rows. The permission only adds titles for windows not seen since boot. To use it, turn on "Live titles from other Spaces" in Settings. Cyclist never requests the permission while that toggle is off. The grant itself is the + button in the Screen Recording pane. While the grant is missing, Settings links straight to that pane.

## Install

### Homebrew

```sh
brew install --cask pszypowicz/tap/cyclist
```

Release builds are signed with a Developer ID certificate and notarized, so Gatekeeper accepts them as-is. Homebrew does not start the app, so open Cyclist once after installing or upgrading.

### Direct download

Grab `Cyclist.dmg` from the [latest release](https://github.com/pszypowicz/cyclist/releases/latest), open it, and drag Cyclist into Applications.

### Build from source

```sh
scripts/build-app.sh
cp -R build/Cyclist.app /Applications/
open /Applications/Cyclist.app
```

The build script signs with your "Developer ID Application" certificate. Releases use the same identity, so the System & App Protection Override grant survives both rebuilds and release installs. Without that certificate, pass `--identity "Apple Development"` or `--identity adhoc` explicitly. A missing identity is a hard error, and the script never falls back to a weaker one. See `scripts/build-app.sh --help` for options.

On first launch, Cyclist asks for the System & App Protection Override permission and starts once you grant it. On macOS 27.3 and later no system prompt appears, so Cyclist opens its Settings window with the steps instead. Cyclist lives in the menu bar and has no Dock icon. The menu holds Settings, About, and Quit. Quit releases every hook, and the native shortcuts return. The Settings window holds the list options, trackpad swipe navigation, and a native Launch at Login toggle. That toggle registers Cyclist in System Settings > General > Login Items. The menu bar icon itself is optional (Settings > General). With the icon hidden, hold the switcher open and press `,` to reach Settings. You can also relaunch Cyclist, because a reopened Cyclist always presents the Settings window. Cmd+Q still quits from that window.

## Configuration

Every setting lives in standard user defaults under the `cz.szypowi.cyclist` domain. The Settings window and `defaults write` use the same mechanism. External writes apply to a running Cyclist immediately:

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
| `showHollowWorkspaces`     | bool   | `false`        |
| `switcherSize`             | string | `default`      |
| `demoHud`                  | bool   | `false`        |
| `switchAppsShortcut`       | string | `cmd+tab`      |
| `switchWindowsShortcut`    | string | `cmd+backtick` |
| `previousSpaceShortcut`    | string | `ctrl+left`    |
| `nextSpaceShortcut`        | string | `ctrl+right`   |

`switcherSize` scales the switcher overlay as one preset: `small`, `default`, `large`, or `extraLarge`. The preset scales text, icons, and spacing together. A larger size reads more easily on a big or high-resolution display. A smaller size fits more windows on screen. A new value takes effect the next time the switcher opens. For system-wide magnification beyond this, macOS Zoom (System Settings > Accessibility > Zoom) enlarges any app.

`demoHud` is for screen recordings. Each hotkey press and trackpad swipe that Cyclist acts on flashes briefly at the bottom of the screen (`⌃→`, `Swipe →`). Chain navigation adds the transition it performs as a second line (`workspace 2 → Safari (fullscreen)`). Keystroke visualizers cannot show these inputs, because Cyclist consumes them before other apps see them.

Shortcut strings are modifiers and a key joined with `+`. The modifiers are `cmd`, `alt`, `ctrl`, and `shift`. Key names include `tab`, `backtick`, `left`, `right`, `up`, `down`, `space`, `return`, letters, and digits. A binding needs at least one modifier other than shift, because shift is the reverse key. A string that breaks these rules is a hard error. Cyclist then quits and never falls back to a default silently. This holds for a bad write before launch and for a bad write while Cyclist runs.

## Known limitations

- Cyclist consumes the Previous/Next Space shortcuts (Ctrl+Left/Right by default) for chain navigation. If you do not want both meanings, disable the equivalent Mission Control shortcuts. You can also turn off "Keyboard Space navigation" in Settings. Quitting Cyclist brings the native behavior back. While Mission Control or App Exposé is open, the shortcuts and the trackpad swipe pass through to macOS. So they keep their native meaning inside the overlay.
- Cyclist also consumes the trackpad Spaces-swipe gesture while "Trackpad swipe navigation" is on. To get the native animated swipe back without quitting, turn off that Settings toggle. One swipe is one step. A long swipe does not scrub across several Spaces.
- While a password field has secure input enabled, macOS withholds keystrokes from event taps, so Cmd+Tab temporarily falls through to the native switcher.
- Same-app window rows for other Spaces rely on the window-server list. Their titles need Screen Recording permission or an earlier sighting of the window. The other-Space rows of the app switcher follow the same rule.
- The AeroSpace bridge speaks the server's socket protocol (version 1) and tracks the workspaces of AeroSpace's focused monitor. With several native desktops the ring only expands the current one.
- The list is keyboard-only. The panel ignores mouse clicks.
- Recording a shortcut captures through the same event tap the shortcuts use, so it needs the System & App Protection Override grant.

## Acknowledgements

Cyclist relies on techniques that other projects worked out first:

- **Near-instant cross-Space jumps** post the synthetic Dock-swipe gesture encoding from the [Space Rabbit](https://github.com/Tahul/space-rabbit) project. These jumps are Ctrl+Left/Right and jumps to the window of another Space. InstantSpaceSwitcher and Spaceman use the same approach. macOS performs no Space transition for a plain app activation. So Cyclist posts the same gesture that a trackpad sends.
- **Window and focus detection** follows the methods of [AltTab](https://github.com/lwouis/alt-tab-macos) and [yabai](https://github.com/koekeishiya/yabai) in two ways. Cyclist reads focus changes, Space membership, and real-window state from the WindowServer's own notification stream and window records. These reads do not use the Accessibility API. The same projects are the source of the tag/attribute predicate that filters out the companion windows of a fullscreen Space.
- **The AeroSpace bridge** talks directly to [AeroSpace](https://github.com/nikitabobko/AeroSpace)'s socket.
