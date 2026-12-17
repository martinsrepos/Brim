<p align="center"><img src="docs/brim-hero.jpg" alt="Brim, the top of your screen, put to work" width="100%"></p>

<p align="center">
  <a href="https://github.com/martinsrepos/Brim/releases/latest"><img src="https://img.shields.io/github/v/release/martinsrepos/Brim?label=download" alt="Latest release"></a>
  <img src="https://img.shields.io/badge/macOS-14%2B-black" alt="macOS 14 or later">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue" alt="MIT licence"></a>
  <a href="https://github.com/martinsrepos/Brim/actions/workflows/codeql.yml"><img src="https://github.com/martinsrepos/Brim/actions/workflows/codeql.yml/badge.svg" alt="CodeQL"></a>
  <a href="https://scorecard.dev/viewer/?uri=github.com/martinsrepos/Brim"><img src="https://api.scorecard.dev/projects/github.com/martinsrepos/Brim/badge" alt="OpenSSF Scorecard"></a>
  <a href="https://github.com/martinsrepos/Brim/issues/new?template=feature_request.yml"><img src="https://img.shields.io/badge/ideas-welcome-5C79F5" alt="Ideas welcome"></a>
</p>

# Brim

[![ko-fi](https://ko-fi.com/img/githubbutton_sm.svg)](https://ko-fi.com/Z1T829JCS8)

**A Dynamic Island for your Mac.** Notifications, music, timers, a teleprompter and the small things your Mac tells you, in one black pill that lives in the notch or floats at the top of any display.

Brim is free and open source. It gets updates often, and new features come from the people who use it: if there's something you'd like it to do, [ask for it](https://github.com/martinsrepos/Brim/issues/new?template=feature_request.yml).

https://github.com/user-attachments/assets/a60711ac-360b-47cd-bfa9-bc87316d16fc

https://github.com/user-attachments/assets/b6e57fea-115d-4773-99e3-25a7d732c283

## What it does

| | |
|---|---|
| <img src="docs/features/music.jpg" alt="Music in the pill"> **Now playing.** Artwork, the song and controls, from any app, browsers included. | <img src="docs/features/timer.jpg" alt="A timer in its own circle"> **Two things at once.** Timers, meetings and downloads split off into their own circle. |
| <img src="docs/features/notifications.jpg" alt="A notification banner"> **Every notification.** Banners from every app, plus volume, brightness, AirPods and more. | <img src="docs/features/panel.jpg" alt="The panel"> **One hover away.** The player, your notifications, a file shelf, a mirror and your own Shortcuts. |
| <img src="docs/features/teleprompter.jpg" alt="The teleprompter"> **A teleprompter under the camera.** It follows your voice, on your Mac only. | <img src="docs/features/lock.jpg" alt="The lock screen"> **On the lock screen.** The pill stays, and notifications only show the app. |

### All features

**Notifications**
- Notifications from every app, with the real app icon
- Your iPhone's notifications too, when macOS shows them on the Mac
- Stacks in the panel, swipe or flick to clear
- Respect Focus
- Private on the lock screen, with the music player, and artwork that fills the screen
- Your own notifications from scripts and Shortcuts

**Music**
- Now playing from any app, browsers included
- Media controls with seek, shuffle, repeat and favourite
- A subtle progress line along the pill
- Song changes that swipe, play and pause that morph

**Live activities**
- Live Activities from your iPhone and other apps (macOS 27), with match scores that update live
- Deliveries, rides and downloads with their progress, like on iPhone
- Two things at once, like iPhone
- Timers, stopwatches and Focus rounds
- Upcoming meetings with Join, and an offer to turn on Do Not Disturb as they start
- Calls with Mute and a waveform that follows your voice
- Reminders with Done, kept in view until you tick them off
- Downloads and AirDrop

**System banners**
- Volume
- Microphone mute
- Monitor brightness, and the MacBook's own screen
- Keyboard backlight, for Logitech MX Keys
- Charger, battery and charge alert (MacBooks)
- Bluetooth accessories connecting

**Devices**
- AirPods battery, like iPhone, with AirPods Pro, AirPods 4 and AirPods Max turning in 3D
- Text Size, with the pill and the panel growing to fit
- Low battery for your keyboard, mouse and trackpad
- Logitech battery

**In the panel**
- Hover to expand
- File Shelf with AirDrop
- Shortcuts buttons
- Mirror
- Keep Awake

**Teleprompter**
- Your script under the camera
- Follow My Voice, on your Mac only
- Script editor with highlights and pause markers

**Look and behaviour**
- Notch or floating island
- From solid black to clear glass
- Clock and weather when idle
- Camera and microphone dots
- Lock screen
- Stays out of the way in full-screen apps and games
- Adjustable sizes, notch wings and sounds
- One-click updates from Settings, or fully automatic ones
- Report a Bug from Settings, with your details filled in

Every feature is explained in the [full guide](docs/GUIDE.md).

## Install

[![ko-fi](https://ko-fi.com/img/githubbutton_sm.svg)](https://ko-fi.com/Z1T829JCS8)

1. Download the **Brim DMG** from the [latest release](https://github.com/martinsrepos/Brim/releases/latest) and drag Brim to Applications.
2. Open it. The first time, macOS says it can't check Brim for malware (it isn't notarized yet): go to **System Settings › Privacy & Security**, scroll down and click **Open Anyway**.
3. To see your notifications, give Brim **Full Disk Access** when it asks. Brim opens the right page for you.

Requires macOS 14 or later. Liquid Glass needs macOS 26.

**Updating:** Brim checks for new versions by itself. When one is out, Settings › About shows **Update**: one click and Brim installs it and opens again, keeping your settings and permissions. Or turn on **Install updates automatically** and it does this by itself at a quiet moment. (Coming from 1.0 or 1.0.1? Install 1.1 from the DMG once; from then on it updates itself.)

## Privacy

Brim asks for each permission only when a feature first needs it, and works without the ones you skip. No account, no analytics. It only goes online for two things: the weather, which gets your city's coordinates and nothing else, and a check with GitHub for a new version once a day, which sends nothing about you (you can turn it off). Notifications are read on your Mac, and Follow My Voice uses on-device speech recognition only. Details in [SECURITY.md](SECURITY.md).

## Build it yourself

You only need Apple's Command Line Tools:

```bash
xcode-select --install
./build.sh install      # builds, copies to /Applications and launches
./build.sh dmg          # makes build/Brim-<version>.dmg
```

## Feedback

- **Ideas:** [request a feature](https://github.com/martinsrepos/Brim/issues/new?template=feature_request.yml).
- **Bugs:** [report a bug](https://github.com/martinsrepos/Brim/issues/new?template=bug_report.yml). For notifications that don't show, attach the Notification Log (menu bar icon › Notification Log).
- **Code:** pull requests are welcome; see [CONTRIBUTING.md](CONTRIBUTING.md).

## More

- [The full guide](docs/GUIDE.md): every feature and setting, permissions, troubleshooting, how it works, limitations
- [Roadmap](docs/ROADMAP.md): what's coming next
- [Security policy](SECURITY.md)
- Credits: weather by Open-Meteo and MET Norway (CC BY 4.0); the Now Playing helper is mediaremote-adapter (BSD 3-Clause); the lock screen layer follows SkyLightWindow (MIT); the AirPods Pro animations are rendered from the [AirPods Pro 3 model by Apple User](https://sketchfab.com/3d-models/airpods-pro-3-2209c17723a54331985cc080eda35266) on Sketchfab (Free Standard licence), the AirPods 4 ones from the [AirPods 4 model](https://sketchfab.com/3d-models/airpods-4-e44730974131402eb496352cab19c82e) on Sketchfab, and the AirPods Max ones from iMeshh's [AirPod Max Style Headphones](https://www.cgtrader.com/free-3d-models/electronics/audio/headphone-0a071c30-fac9-42a5-b49f-5a144e77f003) on CGTrader. Brim includes only the rendered animations, never the models themselves.

MIT licence. Brim isn't affiliated with Apple.
