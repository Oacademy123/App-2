# Fay-hub

`0.3.6-preview` · Windows setup and app management

[Fay-hub on GitHub](https://github.com/Oacademy123/fay-hub-live)

Fay-hub installs Windows apps through WinGet and offers reviewable Windows settings and maintenance tools. The desktop app runs **inside Windows**, not directly in Linux or macOS. The separate `Preview.html` works offline in a browser on all three systems and does not change settings.

## Windows: run the desktop app

Use a supported Windows 11 x64 system with 64-bit Windows PowerShell 5.1. You can also launch from 64-bit PowerShell 7.x on Windows; it opens the built-in Windows PowerShell 5.1 desktop engine. Windows 10 22H2 x64 (build 19045) is a secondary target, not tested in this preview. Windows on ARM is not validated.

1. Open [the repository](https://github.com/Oacademy123/fay-hub-live), and choose **Code → Download ZIP**. In File Explorer, right-click the ZIP and choose **Extract All**. Use a new folder when updating.
2. Open the extracted project folder. **`FayHub.ps1`** includes its layout and app data. To see the design without running code, open **`Preview.html`** instead.
3. Double-click **`Run Fay-hub.bat`** in the extracted folder. It starts Windows PowerShell with the Microsoft startup banner hidden. You do not need to open a PowerShell window or type a command. A Command Prompt window may stay with the app so launch errors remain visible. Use **Exit** in Fay-hub when you are finished.
4. To launch from an existing shell instead, `powershell.exe -NoLogo -NoProfile -STA -File .\FayHub.ps1` starts the built-in host. In PowerShell 7, `pwsh.exe -NoLogo -NoProfile -File .\FayHub.ps1` also works. This does not remove text already printed by an existing shell. Browse and install apps from your standard account.
5. To install an app, make sure Microsoft's **App Installer** is registered for your Windows account. Pick tiles in **Install**, choose **Review install**, and check the package list before confirming. If you just want to browse, WinGet is not needed. For protected Windows tweaks, use an administrator session under the **same** Windows account. Fay-hub stops before writing tweaks if it cannot verify a fresh restore point.

**If the launch stops:** add `-NoExit` before `-File` to keep the error visible. If Windows flags the reviewed script because it came from the internet, check **File Explorer → `FayHub.ps1` → Properties → Unblock** on that one file only, if your own PC's policy permits. Do not change machine-wide policy or bypass work/school restrictions. If you previously downloaded 0.2.1 and saw `Invalid or duplicate app catalog entry`, extract this ZIP into a fresh folder instead of overlaying old files.

### Commit-pinned PowerShell launch

Prefer downloading a reviewed copy and using the batch launcher. A direct PowerShell launch is also possible: use **Copy permalink** on the `FayHub.ps1` file at the revision you reviewed, open the matching **Raw** link, and use that full commit-pinned URL in `irm '<commit-pinned raw URL>' | iex`. This immediately runs what the URL returns. Do not use an unreviewed or branch URL. The app bundle contains its catalog and layout; it writes its own app file to a new `FayHub-live-*` folder under `%LOCALAPPDATA%` and starts the built-in Windows PowerShell 5.1 host in STA. It does not change execution policy, install apps automatically, or suppress Windows approval for Creator.

## Install apps or build Windows media

- **Quick install:** triple-click one selectable app tile to immediately install only that app from Microsoft's WinGet community source, using the same package and source terms as the review flow. The usual **select apps → Review install** option is unchanged. One or two clicks, keyboard selection, info-only tiles, and clicks split across tools do not start an install.
- **Win11 Creator:** obtain a stock [Microsoft Windows 11 x64 ISO and its SHA-256](https://www.microsoft.com/en-us/software-download/windows11). Choose **Browse your PC for an ISO** and click **Inspect ISO**. No code is required. Fay-hub calculates and displays the ISO hash. You can optionally enter Microsoft's SHA-256 to compare the whole file. Without that comparison, Fay-hub checks that the Setup executable has a valid Microsoft signature; that does not prove the whole ISO is original. If Windows requests permission, approve it to open the Creator-only window; the normal Fay-hub window stays open. Inspection lists the available editions in the Creator window. Pick one, choose at least one change, and click **Build ISO**. Review the plan and confirm to start. Selecting an edition does not start the build. The progress bar shows the current build stage, not time remaining. When the ISO has been built and checked, **Save As** opens. Choose a new filename on a local NTFS or exFAT drive. Creator needs at least 40 GB free on the fixed NTFS drive where Windows stores your local app data for temporary work. If you cancel Save As, click **Save As** to reopen it without rebuilding; leaving Creator prompts before discarding an unsaved image. The source stays untouched. Fay-hub uses built-in Windows components and does not download a separate mastering tool. Validate the output in a disposable Windows 11 x64 VM before using it elsewhere.

- **Creator diagnostics:** local `FayHub-Creator-*.log` files are written beside the app, or in `%LOCALAPPDATA%` if that folder is not writable. Expect a separate file for the elevated Creator window. The log marks inspection, stages, failures, and whether Save As opened, was canceled, or finished. Nothing is uploaded. The failure detail can include local file paths; review the log before sharing.
- **Optional image title:** tick **Use a custom Windows image title** and type a name, up to 48 characters. Fay-hub sets the exported WIM/ESD image metadata name and checks it in the finished ISO. It does not rename the installed Windows edition, PC, or desktop branding.
- **Language trimming:** English, Arabic, French, German, Spanish, Chinese, Portuguese and Italian are kept in all installed variants. The option removes only eligible installed language packs and per-language features outside the list. Your input media's required display, system, fallback and Setup languages are preserved even when outside the list. It does not add missing languages, remove shared fonts, alter Setup/WinPE languages, or trim protected theme files. If DISM cannot prove the base and Setup languages or reports pending servicing, retry with language trimming off.
- **Security and Setup:** core protections, bundled themes, and stock Setup sign-in/network behavior remain in place. Fay-hub does not create or change answer files or store credentials.

## Linux: use a Windows VM

1. To view the design only, extract the ZIP and open `Preview.html` in your browser. Installing `pwsh` on Linux does not make the Windows desktop app run natively.
2. For the full tool on an x64 Linux host, set up a Windows 11 x64 virtual machine in a hypervisor supported by your distribution, such as [Oracle VirtualBox](https://www.virtualbox.org/wiki/Linux_Downloads). Enable hardware virtualization if needed. Use the hypervisor's documented Windows 11 requirements, including TPM and Secure Boot support; do not bypass Windows requirements.
3. Download the [Windows 11 x64 ISO from Microsoft](https://www.microsoft.com/en-us/software-download/windows11). Attach it to the new VM, start the VM, and follow Windows setup. Use a valid Windows license and apply updates in the guest.
4. **Inside the Windows VM**, download Fay-hub, and follow the Windows steps above. Apps and settings change the Windows guest, not your Linux host. On an ARM Linux host, use an x64 Windows machine remotely if your hypervisor cannot run an appropriate x64 guest.

## macOS: use Windows, not macOS PowerShell

1. To view the design only, extract the ZIP and open `Preview.html` in your browser.
2. Check **Apple menu → About This Mac**. On an **Intel Mac**, use a hypervisor version that supports your macOS release and Windows 11 x64. Create a VM that meets Windows 11 requirements and install Windows from the [Microsoft x64 ISO](https://www.microsoft.com/en-us/software-download/windows11). Use a valid Windows license and apply updates.
3. On **Apple silicon**, common Windows VM setups use Windows 11 Arm. Microsoft [describes those options](https://support.microsoft.com/en-us/windows/experience/platform-variants/options-for-using-windows-11-with-mac-computers-with-apple-m1-m2-and-m3-chips), but this Fay-hub preview has not been tested on Arm. To use the full tool, use an x64 Windows PC you can access remotely rather than assuming the Arm VM works.
4. Once you're in an x64 Windows guest or remote Windows PC, download and extract Fay-hub **in Windows** and follow the Windows steps above. Fay-hub does not install macOS apps or change macOS settings.

## Files

- `Run Fay-hub.bat`: double-click launcher for Windows.
- `FayHub.ps1`: the Windows app and its startup checks.
- `FayHubData.json`: the built-in layout, catalog, guides, and offline artwork.
- `Preview.html`: a standalone browser preview.
- `PROJECT-NOTES.md`: technical scope and test steps. The public preview uses text badges instead of the original third-party artwork.

This is a preview. The JSON/startup logic and browser preview have automated checks; successful native startup and feature behavior still need checking on Windows. See [project notes](PROJECT-NOTES.md) for details.
