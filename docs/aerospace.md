# AeroSpace integration

If [AeroSpace](https://github.com/nikitabobko/AeroSpace) is open, Cyclist can include its workspaces in Space navigation. The integration is disabled by default. You enable it with the "AeroSpace integration" setting in Settings, or with the `aerospaceIntegration` key. When AeroSpace is not open, AeroSpace is disabled (`aerospace enable off`), or the integration is disabled, Cyclist immediately uses only native behavior.

## Order of workspaces and Spaces

The workspaces take the place of the desktop that holds them in the Space order. Ctrl+Left/Right then moves through `workspace 1 ... workspace N, fullscreen Spaces` as one sequence. When a step goes from a fullscreen Space to the workspaces, it stops on the adjacent workspace in the direction of the step.

Windows in hidden workspaces show in the panel as `workspace N` rows. When you select one of these rows, Cyclist switches to that workspace.

## AeroSpace shortcuts

AeroSpace has its own workspace shortcuts, for example Option+1 to Option+9, which you define in AeroSpace. When one of these shortcuts switches to a workspace on the desktop that holds the workspaces, Cyclist moves you to that desktop. So you can also use these shortcuts from a fullscreen Space. AeroSpace still does the workspace switch, and Cyclist only moves you to the correct native Space.

The "Follow workspace switches" setting controls this behavior. It is enabled by default and applies only while the integration is enabled.

## Hollow workspaces

A hollow workspace is a workspace whose windows are all in native fullscreen. Its windows are on their own fullscreen Spaces, so a visit to the workspace shows an empty desktop. For this reason, Space navigation skips hollow workspaces by default and stops on the fullscreen Space instead. The "Show hollow workspaces" setting (`showHollowWorkspaces`) keeps them in the order.

## Limitations

The integration uses version 1 of the AeroSpace socket protocol. It tracks the workspaces of the monitor that has focus in AeroSpace. If you have several native desktops, Space navigation replaces only the current desktop with the workspaces.
