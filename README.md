# AirPlay Receiver (iPad audio → PC speakers)

Play audio from an iPad (or iPhone/Mac) through a Windows PC's speakers using AirPlay.
This project wraps [uxplay-windows](https://github.com/leapbtw/uxplay-windows) (an open-source
UxPlay port) in a portable, audio-only bundle with a one-click launcher and autostart.

## Quick start

1. Double-click `dist\AirPlayReceiver\Start AirPlay Receiver.cmd`.
2. Allow the Windows Firewall prompt (private network).
3. On the iPad (same Wi-Fi as the PC) open Control Center, tap the AirPlay audio icon and pick **PC-Speakers**.
4. Play something. Sound comes out of the PC.

## Layout

| Path | Purpose |
|---|---|
| `arguments.txt` | UxPlay options (source copy): `-n PC-Speakers -nh -vs 0` |
| `start-airplay.ps1` | Copies the config and restarts the **installed** (winget) app |
| `dist\AirPlayReceiver\` | Portable bundle: `app\`, `arguments.txt`, launcher, short README |
| `dist\AirPlayReceiver.zip` | Same bundle zipped (~106 MB) for copying to another PC |

## Configuration

The app reads `%APPDATA%\leapbtw\uxplay-windows\arguments.txt` (or `%ProgramData%\uxplay-windows\arguments.txt`, which takes priority if it exists). The launcher copies `arguments.txt` there on every start.

- `-n <name>`: name shown on the iPad. **No quotes or spaces**: the app exits silently if the name is quoted.
- `-nh`: don't append the hostname to the name.
- `-vs 0`: no video output (audio only).

Edit `arguments.txt`, then run the launcher again. Use different names if running on several PCs.

## Run on another PC

Unzip `AirPlayReceiver.zip` anywhere and double-click `Start AirPlay Receiver.cmd`. No install is needed. If the iPad can't see the PC, install Bonjour: `winget install Apple.Bonjour`.

Alternatively install from winget: `winget install leapbtw.uxplay`, then run `start-airplay.ps1`.

## Autostart

A Startup shortcut (`shell:startup` → `AirPlay Receiver.lnk`) runs the portable launcher at login. It points to the `dist\AirPlayReceiver` folder, so re-create it if you move that folder. Delete the shortcut to disable autostart.

## Troubleshooting

- **App exits immediately:** check `arguments.txt` for quotes or spaces in the `-n` name.
- **iPad doesn't list the receiver:** same Wi-Fi/subnet (no client isolation), allow the firewall prompt, install Bonjour.
- **Stops working after PC sleep:** restart the "Bonjour Service", then run the launcher.
- **Frozen stream:** disconnect and reconnect from the iPad.

## Uninstall

```powershell
Get-Process uxplay-windows -ErrorAction SilentlyContinue | Stop-Process -Force
winget uninstall --id leapbtw.uxplay -e
winget uninstall --id Apple.Bonjour -e        # optional
Remove-Item "$env:APPDATA\leapbtw" -Recurse   # optional: config
```

Also delete the Startup shortcut and any uxplay Windows Firewall rule.

## Credits

[uxplay-windows](https://github.com/leapbtw/uxplay-windows) and [UxPlay](https://github.com/FDH2/UxPlay). Check their licences before redistributing the bundle.
