# AirPlay receiver (iPad audio -> PC speakers)
Uses Bonjour + uxplay-windows (winget: Apple.Bonjour, leapbtw.uxplay).
- Config: `arguments.txt` (`-vs 0` = audio only). `start-airplay.ps1` copies it to
  `%APPDATA%\leapbtw\uxplay-windows\` and restarts the tray app.
- Use: on the iPad (same Wi-Fi) pick "PC-Speakers" in AirPlay audio output.
- Allow uxplay-windows through Windows Firewall (private network) if prompted.
- After PC sleep: restart Bonjour Service, then run start-airplay.ps1.
Note: do not put quotes/spaces in the -n name; uxplay-windows exits silently if you do.
