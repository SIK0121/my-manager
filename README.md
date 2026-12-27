# My Manager

English | [한국어](README.ko.md)

My Manager is a Windows desktop app for checking and managing your PC in one place: running programs, network connections, disks, files, installed apps, startup apps and services.

![Installed apps, shown with sample data](docs/screenshot.png)

## Features

- **PC Info**: Windows, processor, memory, graphics card, disks and network at a glance.
- **Processes**: See apps and background processes with what each one is for, and end the ones you don't need. Processes that Windows needs are protected.
- **Network**: See which programs are communicating and through which port, and block or allow a connection with a switch.
- **Disk**: Drives, partitions, activity and health.
- **Files**: Scan drives or a single folder. View videos, documents, music, pictures, large files and old files, then select several (hold Shift for a range) and move them to the Recycle Bin. Double-click a file to open it. **Free up space** clears temporary files.
- **Apps**: Installed apps with size and last used date. Uninstall them from here.
- **Startup apps**: Turn startup apps and services on or off, and change a service's startup type.
- **History**: Programs you ended, ready to run again.
- **Shortcuts**: Task Manager, Network Connections, Disk Management, Device Manager, Services, Windows Defender Firewall, System Configuration, Registry Editor and Command Prompt.
- Save a system report as PDF, HTML or CSV.
- Available in Korean, English, Japanese, Simplified Chinese and Spanish. Change it in **View > Language**.

## Install

Download `MyManager-version-Windows.zip` from [Releases](../../releases), unzip it and run the installer. You need 64-bit Windows 10 or later.

The app isn't signed with a developer certificate, so you'll see a security warning the first time. Select **More info**, then **Run anyway**.

My Manager runs as an administrator, because ending processes, changing services and blocking connections need it.

## Your data

Everything stays on your PC. The main program has no code that sends data, and the installer adds a Windows Firewall rule that blocks its outbound traffic. Only the separate update checker connects to the internet. Shortly after the app starts, every six hours while it runs, once a day in the background, and when you select **Check for updates**, it reads [version.txt](version.txt) from this repository. It sends no information about you or your PC, but GitHub can see your IP address, as with any website. You can turn off the daily check in **Help > Notify me of new versions**. Problem reports are saved as a file on your PC. You decide whether to send them.

When a new version is available, a notice appears at the top of the window, or above the tray icon if the app is in the tray. To turn off notices and automatic checks, clear **Help > Notify me of new versions**.

## Known limits

- A drive scan shows up to 10,000 files in each view. A folder scan shows every file.
- Changing the language restarts the app, so scan results and graph history are cleared.
- Files on removable drives can't be moved to the Recycle Bin.

## Build from source

The build runs on Linux. Install `mingw-w64` and `nsis`, then run:

```bash
bash build.sh
UPDATE_URL=https://your-address/version.txt bash build.sh   # use your own update address
```

The installer is created at `dist/MyManager-Setup-version.exe`.

| Path | Contents |
|---|---|
| `src/main.cpp` | Window and screens |
| `src/gfx.cpp`, `src/icons.h` | Drawing and icons |
| `src/lang.cpp` | Interface text for each language |
| `src/proc.cpp`, `net.cpp`, `disk.cpp`, `files.cpp` | Processes, network, disks, files |
| `src/apps.cpp`, `services.cpp`, `startup.cpp`, `cleanup.cpp` | Apps, services, startup apps, cleanup |
| `src/updater.cpp` | Update checker (a separate program) |
| `installer` | Windows installer |

Code comments are in Korean.

### Update file

Put a UTF-8 `version.txt` like this at the update address. `sha256` is the value from `sha256sum` for the installer.

```
version=1.1.5
url=https://your-address/MyManager-Setup-1.1.5.exe
sha256=64-character value
notes=One line shown in the notification
```

## Author and license

This is a personal project by [@SIK0121](https://github.com/SIK0121). It's free to use and comes with no support or warranty. Send questions and bug reports through [Issues](../../issues).

The source code is released under the [MIT License](LICENSE). Third-party material is listed in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

This app isn't affiliated with Microsoft.
