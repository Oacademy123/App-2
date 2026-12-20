# Fay-hub project notes

## Windows test plan

Use a disposable VM with snapshots, no work accounts, and no personal data. Record the commit, edition/build, architecture, PowerShell version, App Installer version, System Protection state, and outcome. For each Windows VM, run the commands below from the extracted folder as a standard user. Use an operating system with current security updates. Start with a currently supported Windows 11 x64 VM; repeat on Windows 10 22H2 x64 only if required. Do not bypass system or organization policies to get a pass.

```powershell
powershell.exe -NoProfile -File .\FayHub.ps1 -SelfTest
powershell.exe -NoProfile -STA -File .\FayHub.ps1 -StartupTest
pwsh.exe -NoProfile -File .\FayHub.ps1 -SelfTest
pwsh.exe -NoProfile -File .\FayHub.ps1 -StartupTest
```

`-StartupTest` builds and opens the real window, then closes it as soon as it renders. Expect `Fay-hub startup check passed.` from each host. Neither test runs installers, applies tweaks, or writes a restore point. Do not treat simulated legacy JSON output as a native pass.

| Check | Pass condition |
| --- | --- |
| JSON startup regression | Run `powershell.exe -NoProfile -File .\FayHub.ps1 -SelfTest` in the extracted folder before opening WPF. The 216 installable catalog tiles, guide entries, and icon bundle load without an `Invalid or duplicate app catalog entry` error. The suite must finish without changing settings. |
| Launch and idle | Windows PowerShell 5.1, 64-bit, STA opens all four workspaces and finds all named controls. No app install, telemetry, or settings modification on open. The app closes properly. |
| Visual and keyboard | Inspect native WPF at 100%, 125% and 150% DPI; tab labels, search, tile text, tooltips, review dialogs and action rail remain readable. Scrolls stay within panels. Tab/Shift-Tab, access keys, Space for a tile, Escape to dismiss settings, and font/theme switches work. Save native screenshots after this pass. |
| Offline app artwork | With the VM disconnected, browse all ten app categories. Check product artwork and alignment beside titles, verify the Lazygit fallback, and confirm no HTTP request on startup. On a disposable copy, test a missing `FayHubData.json` and confirm the startup message tells you which file is missing. Restore it before proceeding. |
| App catalog and views | Browse all ten categories, search by exact ID, pick an app, and switch category. Hidden picks still appear in review; presets replace selection without running anything. Test selected-only, installed-only and collapse/expand. Info-only entries are disabled and explain why. |
| Import, export and report | Round-trip an app list. Unknown IDs, duplicate IDs, malformed JSON and oversized files leave selection unchanged. Confirm the environment report contains no identifiers or app names. Check settings menu using keyboard. |
| Missing App Installer and alternate source | Apps remain browsable but install/update actions are disabled when App Installer is not registered. Do not configure third-party sources on a normal system. On a disposable VM, verify that the app refuses a source whose local metadata does not match Microsoft's default. |
| Install, update and uninstall | On a standard account, install 7-Zip, compare tile codes to WinGet, retry without upgrading, show it in installed-catalog results, run a selected update where applicable, and uninstall via explicit review. Ensure app status reflects actual exit codes and no duplicate batch starts. |
| Installed catalog update and queue | Compare WinGet-matched installed catalog IDs to native WinGet. Before update, exact apps must be listed in review. Cancel, then confirm a second review and stop after the current app. Unlisted apps remain untouched. |
| Elevation | Verify the standard account cannot apply new tweaks or run the protected-file scan; elevated launch turns off app batch actions. On an admin-capable account, run under the same account, never an alternate sign-in. |
| Checkpoint fail-closed | Turn System Protection off on the VM, apply a tweak, and confirm no registry edit. After checking Windows' restore-point creation limit, repeat within the limit and verify no bypass, no registry change, and a clear status. Then test Restore point only without applying any tweak. |
| Apply and Undo | With a fresh checkpoint, apply two chosen settings in one batch. Verify a new Fay-hub restore point, the per-user backup, and the two settings. Verify single undo, undo all, an originally absent value, and a conflict with a third value. After undo, keys and unrelated values stay untouched. |
| Config and Updates | Verify optional-feature shortcuts and legacy panels. Updates opens Windows Settings for pause or resume, restart options (when pending), active hours, and history; Fay-hub itself changes neither policies nor settings. Confirm that the Creator tab is absent and that passing an old Creator resume parameter does not open it. |
| Triple-click quick install | In a standard session with App Installer, try one click, two clicks, movement to other tiles, keyboard, and a busy queue. None starts anything. Then triple-click one tile (including in selected-only view) and confirm the log shows exactly one install for that ID and no selection batch ran. Verify ordinary Review install still shows and reviews the selected list. |

The native checks above are pending. The offline `-SelfTest` suite covers data validation and pure logic only; the separate `Preview.html` runs no Windows actions. Only mark a runtime check passed after observing it on the target OS.

## Separate Image Lab test

The main app does not expose the Win11 Creator workspace in this revision. The separate [Image Lab ZIP](Fay-hub-Image-Lab-Windows11-Test.zip) contains read-only diagnostics and the comparison tabs. Its source and test instructions are in the ZIP; native behavior has not been verified.

## Public preview

This copy uses text badges instead of third-party artwork. It contains no reference screenshots or private project history. The Creator stage queue is tested across a real PowerShell worker runspace; native WPF, the Windows UAC path and end-to-end ISO creation still need a Windows retest. The browser design preview only simulates the flow.
