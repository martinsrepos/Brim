# Roadmap

What's planned for Brim. Ideas and requests are welcome: [open a feature request](https://github.com/martinsrepos/Brim/issues/new?template=feature_request.yml).

## Done in 1.5.0 (testing, not released yet)

- **Install updates automatically** (Settings › About, off by default): Brim installs a new version by itself at a quiet moment (not during a call, a silenced meeting, the teleprompter, or with the panel open) and tells you afterwards with a banner.
- **Report a Bug** in Settings › About and the menu bar menu: opens the bug form on GitHub with your Mac, macOS, Brim version and style filled in, and makes the diagnostics report and shows it in Finder, ready to drag in. Nothing is sent until you press Submit.
- **Choose which player Brim controls.** When a video plays in Safari and a song is loaded in Music or Spotify, a small switch button by the player's name ("⇄ Music") moves the island, the panel and the controls to it, and back.
- **Ready for macOS 27.3.** Apple's own Live Activities for things Brim already shows (the song, FaceTime, AirDrop) are left out, so nothing shows twice. Settings › Permissions lists the folders Full Disk Access needs to cover, and whether each can be read, for when Full Disk Access is limited to chosen folders.

- A meeting stays in the panel for as long as it's going on, showing "Now · until 22:30", instead of leaving five minutes after it starts. If the next meeting is coming up, both show. Every meeting card has an × to hide it in Brim (it stays in Calendar). The pill still lets go of a meeting five minutes in.
- Do Not Disturb for meetings survives Brim restarting (after an update, say): Brim remembers it turned it on and still turns it off when the call hangs up or the meeting ends. Before, a restart mid-meeting made Brim forget, so Do Not Disturb stayed on.
- Do Not Disturb for meetings follows the call even with calls hidden from the island (Settings › Live Activities › Calls off).
- A repeating meeting is asked about every time it comes round, not only the first time Brim sees it. A meeting you already answered isn't asked about again after a restart.
- macOS's "you're talking while muted" notice during a call shows as "Your Mic Is Muted" with a crossed-out mic, instead of "Mutecontrolusernotifications". It shows as a banner even with Do Not Disturb on (it's about your own call), and isn't kept in the list.
- The Notification Log notes each time Do Not Disturb for meetings turns on or off, and why.
- Live Activities with a blank in their text show it filled in: Deliveroo's "%{countdown} left to add more..." reads "12 min left to add more..." and counts down, and the line goes once the time is up. Apps that send a list of steps ("Ordered", "Preparing", "Nearby") show their real message as the title instead of the first step's name, and the bar fills to the step you're at instead of sitting at 10%. A delivery window ("15:35–15:55") shows its latest time in the pill, so it isn't cut off.
- **Clock timers on macOS 27.3.** A timer started in the Mac's Clock app shows in Brim as "Timer" with Clock's icon, the length ("15 min timer") and a countdown that ticks every second, with a ring that empties in the circle, instead of "mobiletimerd" and "899 min". A paused timer shows the time left and "Paused"; when it rings, "Timer done". Any Live Activity that gives its time left in seconds shows the right number of minutes.

## Done in 1.4.11

- While Brim has Do Not Disturb on for a meeting, the meeting's card in the panel has a Turn Off button.
- The small "Brim Focus On" notice Shortcuts posts each time Brim runs it no longer shows in Brim.

## Done in 1.4.10

- As a meeting starts, the island can ask "Turn on Do Not Disturb?" with Turn On and Not Now, and turns it off again when the meeting's call hangs up (or at the calendar's end time if there was no call). Calls without a calendar event never ask. Brim makes the two small shortcuts this needs by itself (Settings › Live Activities › Offer Do Not Disturb).
- The hotspot notice reads properly: "No Internet on This Wi-Fi" with your iPhone's hotspot offered, instead of "Autohotspot" twice, and a click opens Wi-Fi settings.

## Done in 1.4.9

- iPhone notifications show the app's real name and icon (Vinted instead of "Fr"), taken from the copies of your iPhone's apps macOS keeps for iPhone Mirroring. Live Activities from iPhone apps get these icons too.

## Done in 1.4.8

- **iPhone notifications in Brim.** With "Allow notifications from iPhone" on, your iPhone's notifications show in the island and the list, with the iPhone app's icon and a small iPhone mark. Apps that are on the Mac too are skipped, so nothing shows twice. Clicking one opens iPhone Mirroring.
- Duolingo's streak reminder (and Live Activities like it) shows properly: the countdown ticking every second, "Last chance, Martin!" as its line, and its card's colour, which changes with the message. In the circle, a ring in that colour empties as the time runs out. Picture and style names (like Duo's "terminator") no longer show up as text, and the lines meant for after the activity runs out wait until then.
- In a tall panel, the file shelf sits under the player, filling the space that used to be empty, and the notifications keep the whole right side.
- Keep Open While Adjusting switches itself off when you close Settings.

## Done in 1.4.7

- Live Activities in the pill show their main line on top and the details under it, like a song and its artist, and the app's icon is a little smaller so it sits like the artwork.

## Done in 1.4.6

- Closing the teleprompter lets go of the microphone completely, so AirPods go back to stereo instead of staying in their mono headset sound. On a MacBook or iMac it listens through the Mac's own microphone, so they don't switch at all.

## Done in 1.4.5

- Calls in the pill show the app and the time together ("FaceTime • 2:14"), and the waveform on the right now moves with your voice.

## Done in 1.4.4

- The teleprompter section keeps the panel open while you fetch a script from Finder, so a dragged file lands in the teleprompter instead of on the shelf.
- Pasting into the script editor works again, from any app.
- LaunchOS and other full-screen launchers tuck the island away, so their search field isn't hidden behind it.
- On the lock screen, the artwork fills the screen only for Apple Music and Spotify; from a browser it stays in the card.

## Done in 1.4.3

- AirPods follow what you do instead of a timer. Opening the case next to the Mac shows Nearby with the battery, putting them in shows Connected, and then nothing until they disconnect. Putting them back in the open case shows Disconnected only. Moving them between your iPhone and Mac shows Connected or Disconnected once, as it happens, with no more missing or late banners.

## Done in 1.4.2

- AirPods are quieter. The case card shows only at the moment the lid opens (not every few minutes while you wear them), each device gets at most one banner every ten minutes, and opening the case and putting them in shows one card instead of two.
- A notification an app keeps re-sending unchanged shows once. During a FaceTime call on your iPhone, the Mac's "move this call" notification no longer pops up every few seconds.

## Next major update

- Nothing planned here right now: ideas welcome.

## Done in 1.2

- Cleared notifications stay cleared after a restart or an update, and only the last six hours come back at startup.
- Timers, stopwatches, Focus rounds and breaks show their symbol inside the pill's ring.
- The page dots in the circle sit inside the progress ring, so the artwork and the time look centered.

## Done in 1.3

- Live Activities from your iPhone and other apps in the island, with live match scores, banners for goals and important updates, real app icons, and a card per activity in the panel.
- A subtle progress line along the music pill.
- Reminders stay in view until you tick them off or hide them, even when they're late.
- The panel steps back for Spotlight, and the header never runs past the panel.
- MacBook brightness keys show Brim's brightness banner, and the widest panel is no longer cut off in the notch style.

## Done in 1.4

- Truer Liquid Glass: Apple's clear glass, with the black inside it, so the edges keep their lens effect from clear to solid black.
- A music player card on the lock screen. Click the artwork and it fills the screen.
- AirPods Pro, AirPods 4 and AirPods Max turn in 3D in their banners: the earbuds, the open case, and the closed case.
- Text Size in Appearance; the pill, banners and panel grow with it.
- A wider panel gives the extra room to the notifications.
- A small waveform on calls (decorative; Brim doesn't use the microphone for it).
- Live Activities with progress (scans, cleanups, downloads) show a filling ring and a check mark when done.
- Deliveries and rides read properly: the app's title, status, short text and progress bar, in the app's colour, also on the lock screen.

## Done in 1.4.1

- Text Size is Default, Large or Extra Large. With larger text the player's artwork, controls and spacing grow in step, and the panel grows only as much as it needs, so there's no empty space under the player.
- The code is scanned by GitHub's CodeQL on every change, the repository has an OpenSSF Scorecard, releases are immutable, and every DMG comes with a signature you can check.

## Next

- **Siri and Shortcuts.** Brim's actions in Siri, Spotlight and Shortcuts: start a timer, the stopwatch or a focus session, Keep Awake, join the meeting, mute the call, start the teleprompter. Built and working, but macOS only runs an app's actions when it's signed with a certificate from Apple (one with a Team ID), so it waits for Brim to move to an Apple Developer ID. That move also needs one release that accepts both certificates, so updates keep working.
- **3D clips for Beats**, rendered like the AirPods ones.

## Watching

- **Logitech devices after sleep.** Some devices may not reconnect to Brim until the next wake, so their battery banners could be missing for a while. Looking into it if it shows up again in reports.
