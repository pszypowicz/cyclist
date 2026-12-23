# Configuration reference

This page describes the details of the switcher and Space navigation, and lists every setting. For installation and the shortcuts, see the [README](../README.md).

## Switcher

The app switcher lists apps in most-recently-used order. Within an app, the rows are in the order in which you last used each window. The window switcher lists the windows of the frontmost app in the same order.

A quick tap of Cmd+Tab returns to the previous window, wherever that window is. The tap also switches between two windows of the same app, and between Spaces or AeroSpace workspaces. A quick tap of Cmd+` switches between the last two windows of the app.

If a shortcut press finds nothing to switch to, the panel still opens with one line that tells you so (`No windows found for Safari`). When you release the shortcut, the panel closes. If you released the shortcut already, the panel closes by itself after a short time.

If rows remain after Quit or Close in the app switcher, the panel stays open and the selection moves to an adjacent row. If the panel shows apps with no open window and you close the last window of an app, Cyclist moves that app below the divider after the window really closes. In the window switcher, Quit closes the panel, because every row belongs to that app.

## Titles of windows in other Spaces

Cyclist keeps a cache of each title that it sees while a window is visible, and uses it for the rows of windows in other Spaces. A cached title can be out of date, and a window that Cyclist did not see after the Mac started has no cached title.

With "Live titles from other Spaces" enabled and the Screen Recording permission granted, these rows show the current titles. Cyclist does not request the permission while the setting is disabled. To grant it:

1. In Settings, enable "Live titles from other Spaces".
2. Click "Open Pane" to open the Screen Recording pane. Settings shows this button while the grant is missing.
3. Click + in the pane.
4. Add Cyclist.

## Space navigation

Ctrl+Left/Right moves through the native Spaces of the active display in Mission Control order. The active display is the display with the menu bar. This order includes user desktops and fullscreen Spaces. When Cyclist arrives on a desktop that has windows, it focuses the top window.

The trackpad swipe does the same navigation. It uses three or four fingers, as set in System Settings > Trackpad > More Gestures. The system gesture must stay enabled, because macOS sends the gesture events only while it is enabled. When you disable "Trackpad swipe navigation", the native animated swipe returns.

If you want Ctrl+Left/Right to have only the Cyclist meaning, you can disable the equivalent Mission Control shortcuts.

## User defaults

Cyclist keeps each setting in the standard user defaults, in the `cz.szypowi.cyclist` domain. The Settings window and `defaults write` change the same values. A change from outside the Settings window applies immediately while Cyclist is open:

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

### Panel size

`switcherSize` sets the size of the panel to one of four presets: `small`, `default`, `large`, or `extraLarge`. Each preset scales text, icons, and spacing together. A new value applies the next time the panel opens.

### Shortcut strings

A shortcut string is modifiers and a key, joined with `+`. The modifiers are `cmd`, `alt`, `ctrl`, and `shift`. Key names include `tab`, `backtick`, `left`, `right`, `up`, `down`, `space`, `return`, letters, and digits. A shortcut needs at least one modifier other than shift, because shift is the reverse key.

A string that breaks these rules is a hard error. Cyclist then quits and does not silently use a default instead. This rule applies to a bad write before launch and to a bad write while Cyclist is open.

When you record a new shortcut in Settings, Cyclist captures it through the same event tap that the shortcuts use. An event tap is a system hook that gets key presses before apps get them. So this step also needs the System & App Protection Override grant.

### Labels for screen recordings

`demoHud` is for screen recordings. When it is enabled, Cyclist briefly shows each shortcut press and trackpad swipe that it acts on (`⌃→`, `Swipe →`) at the bottom of the screen. For Space navigation, a second line shows the transition that the step makes (`workspace 2 → Safari (fullscreen)`). Keystroke visualizers cannot show these inputs, because Cyclist consumes them before other apps get them.
