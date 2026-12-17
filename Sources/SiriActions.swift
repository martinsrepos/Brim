#if SIRI
import AppIntents
import AppKit

/// Brim's actions for Siri, Spotlight and the Shortcuts app (App Intents):
/// timers, the stopwatch, Keep Awake, the teleprompter, the next meeting and
/// the call's mute. Each one does what the same button in Brim does.
///
/// Siri finds them through a small file the build makes with Xcode's tools
/// (see build.sh). Off for now (built only with BRIM_SIRI=1): macOS only runs
/// an app's actions when its certificate comes from Apple, with a Team ID,
/// and Brim's releases are signed with their own certificate.

/// Where the actions reach the running app. Set at launch.
@MainActor
enum BrimActions {
    static weak var vm: NotchViewModel?
}

enum SiriActionError: Error, CustomLocalizedStringResourceConvertible {
    case notReady
    case noMeetingLink
    case noCall
    case noScript

    var localizedStringResource: LocalizedStringResource {
        switch self {
        case .notReady: return "Brim isn't ready yet. Try again in a moment."
        case .noMeetingLink: return "Your next meeting has no Zoom, Meet, Teams, Webex or FaceTime link."
        case .noCall: return "There's no call going on right now."
        case .noScript: return "There's no script in the teleprompter yet. Add one in Brim first."
        }
    }
}

@MainActor
private func brim() throws -> NotchViewModel {
    guard let vm = BrimActions.vm else { throw SiriActionError.notReady }
    return vm
}

struct StartTimerIntent: AppIntent {
    static let title: LocalizedStringResource = "Start a Timer"
    static let description = IntentDescription("Starts a timer in Brim's island.")

    @Parameter(title: "Minutes", default: 10, inclusiveRange: (1, 600))
    var minutes: Int

    static var parameterSummary: some ParameterSummary {
        Summary("Start a \(\.$minutes) minute timer")
    }

    @MainActor
    func perform() async throws -> some IntentResult & ProvidesDialog {
        try brim().timer.startTimer(minutes: Double(minutes))
        return .result(dialog: "Timer set for \(minutes) minutes.")
    }
}

struct StartStopwatchIntent: AppIntent {
    static let title: LocalizedStringResource = "Start the Stopwatch"
    static let description = IntentDescription("Starts a stopwatch in Brim's island.")

    @MainActor
    func perform() async throws -> some IntentResult {
        try brim().timer.startStopwatch()
        return .result()
    }
}

struct StartFocusSessionIntent: AppIntent {
    static let title: LocalizedStringResource = "Start a Focus Session"
    static let description = IntentDescription("25 minutes of focus, then a 5 minute break, in Brim's island.")

    @MainActor
    func perform() async throws -> some IntentResult {
        try brim().timer.startFocus()
        return .result()
    }
}

struct StopTimerIntent: AppIntent {
    static let title: LocalizedStringResource = "Stop the Timer"
    static let description = IntentDescription("Stops Brim's timer or stopwatch.")

    @MainActor
    func perform() async throws -> some IntentResult {
        try brim().timer.stop()
        return .result()
    }
}

struct KeepAwakeIntent: AppIntent {
    static let title: LocalizedStringResource = "Keep the Mac Awake"
    static let description = IntentDescription("Turns Brim's Keep Awake on or off.")

    @Parameter(title: "On", default: true)
    var on: Bool

    static var parameterSummary: some ParameterSummary {
        Summary("Keep Awake \(\.$on)")
    }

    @MainActor
    func perform() async throws -> some IntentResult {
        let vm = try brim()
        if on { vm.keepAwake.start(for: nil) } else { vm.keepAwake.stop() }
        return .result()
    }
}

struct JoinMeetingIntent: AppIntent {
    static let title: LocalizedStringResource = "Join My Meeting"
    static let description = IntentDescription("Opens the video link of the meeting going on now, or the next one.")

    @MainActor
    func perform() async throws -> some IntentResult {
        let vm = try brim()
        let event = vm.ongoingEvent?.joinURL != nil ? vm.ongoingEvent : vm.upcomingEvent
        guard let link = event?.joinURL else { throw SiriActionError.noMeetingLink }
        NSWorkspace.shared.open(link)
        return .result()
    }
}

struct MuteCallIntent: AppIntent {
    static let title: LocalizedStringResource = "Mute or Unmute My Call"
    static let description = IntentDescription("Switches the Mac's microphone off or back on during a call.")

    @MainActor
    func perform() async throws -> some IntentResult {
        let vm = try brim()
        guard vm.currentCall != nil else { throw SiriActionError.noCall }
        vm.toggleCallMute()
        return .result()
    }
}

struct StartTeleprompterIntent: AppIntent {
    static let title: LocalizedStringResource = "Start the Teleprompter"
    static let description = IntentDescription("Starts the teleprompter with your most recent script.")

    @MainActor
    func perform() async throws -> some IntentResult {
        let vm = try brim()
        guard let script = vm.scripts.scripts.first else { throw SiriActionError.noScript }
        vm.prompter.start(script)
        return .result()
    }
}

/// What you can say to Siri. Every phrase has to name the app.
struct BrimShortcuts: AppShortcutsProvider {
    static var appShortcuts: [AppShortcut] {
        AppShortcut(intent: StartTimerIntent(),
                    phrases: ["Start a timer in \(.applicationName)", "\(.applicationName) timer"],
                    shortTitle: "Start a Timer", systemImageName: "timer")
        AppShortcut(intent: StartStopwatchIntent(),
                    phrases: ["Start the stopwatch in \(.applicationName)", "\(.applicationName) stopwatch"],
                    shortTitle: "Stopwatch", systemImageName: "stopwatch")
        AppShortcut(intent: StartFocusSessionIntent(),
                    phrases: ["Start a focus session in \(.applicationName)"],
                    shortTitle: "Focus Session", systemImageName: "brain.head.profile")
        AppShortcut(intent: StopTimerIntent(),
                    phrases: ["Stop the timer in \(.applicationName)"],
                    shortTitle: "Stop Timer", systemImageName: "stop.circle")
        AppShortcut(intent: KeepAwakeIntent(),
                    phrases: ["Keep my Mac awake with \(.applicationName)", "\(.applicationName) keep awake"],
                    shortTitle: "Keep Awake", systemImageName: "cup.and.saucer.fill")
        AppShortcut(intent: JoinMeetingIntent(),
                    phrases: ["Join my meeting with \(.applicationName)", "\(.applicationName) join meeting"],
                    shortTitle: "Join Meeting", systemImageName: "video.fill")
        AppShortcut(intent: MuteCallIntent(),
                    phrases: ["Mute my call with \(.applicationName)", "\(.applicationName) mute"],
                    shortTitle: "Mute Call", systemImageName: "mic.slash.fill")
        AppShortcut(intent: StartTeleprompterIntent(),
                    phrases: ["Start the teleprompter in \(.applicationName)"],
                    shortTitle: "Teleprompter", systemImageName: "text.alignleft")
    }
}
#endif
