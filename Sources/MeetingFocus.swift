import AppKit

/// Do Not Disturb for meetings. When a meeting from Calendar starts and no
/// Focus is on, Brim asks in the island: "Turn on Do Not Disturb?", Yes or
/// Not Now. Yes turns it on, and Brim turns it off again when the meeting
/// ends (only if it was Brim that turned it on, and it's still on).
///
/// macOS has no way for an app to switch Focus itself; Apple only allows it
/// through Shortcuts. So Brim makes two one-action shortcuts, "Brim Focus On"
/// and "Brim Focus Off" (Set Focus › Do Not Disturb › On / Off), signs them
/// with macOS's own `shortcuts sign`, and opens them: the Shortcuts app asks
/// you once to add each one. After that Brim runs them by name.
@MainActor
@Observable
final class MeetingFocus {
    static let onName = "Brim Focus On"
    static let offName = "Brim Focus Off"

    enum Setup: Equatable {
        case checking
        /// Both shortcuts are there.
        case ready
        /// One or both are missing.
        case missing
        /// Waiting for you to click Add Shortcut in the Shortcuts app.
        case adding
        case failed(String)
    }

    private(set) var setup: Setup = .checking

    /// Settings › Live Activities › Do Not Disturb for Meetings.
    private(set) var isEnabled: Bool = UserDefaults.standard.bool(forKey: "offersMeetingFocus")

    /// Asks the island to show the prompt (set by the app).
    @ObservationIgnored var onPrompt: ((CalendarMonitor.Event) -> Void)?

    /// Meetings already asked about, so each is asked once (kept across
    /// restarts, so an update mid-meeting doesn't ask again).
    @ObservationIgnored private var asked: [String] = UserDefaults.standard.stringArray(forKey: "meetingFocusAsked") ?? []
    /// The meeting Brim turned Do Not Disturb on for, and when it ends.
    private(set) var turnedOnUntil: Date?
    private(set) var turnedOnFor: String?
    @ObservationIgnored private var turnedOnAt = Date.distantPast
    /// A call was going during that meeting: its end is the meeting's end.
    @ObservationIgnored private var sawCall = false
    /// Right after Brim starts, the call takes a moment to be noticed again:
    /// no "the call ended" until then.
    private let launchedAt = Date()

    /// Brim turned Do Not Disturb on for the meeting going on now.
    var isOnForMeeting: Bool { turnedOnUntil != nil }

    /// Brim turned Do Not Disturb on for this meeting (its card shows Turn Off).
    func isOn(for event: CalendarMonitor.Event) -> Bool {
        guard turnedOnUntil != nil else { return false }
        return turnedOnFor == nil || turnedOnFor == event.id
    }

    init() {
        // Brim restarting mid-meeting (an update, say) still turns it off
        // afterwards.
        if let saved = UserDefaults.standard.dictionary(forKey: "meetingFocusState"),
           let until = saved["until"] as? Date {
            turnedOnUntil = until
            turnedOnFor = saved["event"] as? String
            turnedOnAt = saved["at"] as? Date ?? .distantPast
            sawCall = saved["sawCall"] as? Bool ?? false
            Self.note("Meeting Focus: still on from before Brim restarted, until \(until.formatted(date: .omitted, time: .shortened))\(sawCall ? ", off when the call ends" : "")")
        }
    }

    func setEnabled(_ on: Bool) {
        isEnabled = on
        UserDefaults.standard.set(on, forKey: "offersMeetingFocus")
        if on {
            refresh { [weak self] in
                guard let self, self.setup == .missing else { return }
                self.install()
            }
        }
    }

    // MARK: The meeting

    /// Called every few seconds with the next meeting, whether a Focus is
    /// on, and whether a call is going (FaceTime, Zoom, Teams...).
    func check(next event: CalendarMonitor.Event?, focusOn: Bool, callActive: Bool) {
        let now = Date()
        // You turned it off yourself (Control Center, the menu bar): nothing
        // left for Brim to undo. Focus takes a few seconds to show as on.
        if turnedOnUntil != nil, !focusOn, now.timeIntervalSince(turnedOnAt) > 20,
           now.timeIntervalSince(launchedAt) > 20 {
            clear()
            Self.note("Meeting Focus: Do Not Disturb was turned off outside Brim")
        }
        // The meeting Brim silenced is over: Do Not Disturb off again. With a
        // call, that's when the call hangs up, early or late; without one,
        // at the end time in the calendar.
        if let until = turnedOnUntil {
            if callActive, !sawCall {
                sawCall = true
                save()
                Self.note("Meeting Focus: call noticed, Do Not Disturb goes off when it ends")
            }
            let settled = now.timeIntervalSince(launchedAt) > 20
            let callEnded = sawCall && !callActive && settled
            let timeUp = !sawCall && now >= until
            if callEnded || timeUp {
                clear()
                if focusOn { run(Self.offName) }
                Self.note("Meeting Focus: Do Not Disturb off (\(callEnded ? "the call ended" : "the meeting's end time"))")
            }
        }
        // Only meetings in your calendar are offered Do Not Disturb, not
        // calls on their own.
        guard isEnabled, setup == .ready, !focusOn, let event else { return }
        // From a minute before it starts until it's half over.
        let startsIn = event.start.timeIntervalSince(now)
        let halfway = event.start.addingTimeInterval(event.end.timeIntervalSince(event.start) / 2)
        guard startsIn <= 60, now < halfway, event.end > now, !asked.contains(event.id) else { return }
        asked.append(event.id)
        if asked.count > 50 { asked.removeFirst(asked.count - 50) }
        UserDefaults.standard.set(asked, forKey: "meetingFocusAsked")
        onPrompt?(event)
    }

    /// You said yes in the island.
    func turnOn(for eventID: String, until end: Date) {
        run(Self.onName)
        turnedOnUntil = end
        turnedOnFor = eventID
        turnedOnAt = Date()
        sawCall = false
        save()
        Self.note("Meeting Focus: Do Not Disturb on until \(end.formatted(date: .omitted, time: .shortened))")
    }

    /// The panel's Turn Off: Do Not Disturb off now, before the meeting's over.
    func turnOff() {
        guard turnedOnUntil != nil else { return }
        clear()
        run(Self.offName)
        Self.note("Meeting Focus: Do Not Disturb off (Turn Off in the panel)")
    }

    private func clear() {
        turnedOnUntil = nil
        turnedOnFor = nil
        sawCall = false
        UserDefaults.standard.removeObject(forKey: "meetingFocusState")
    }

    private func save() {
        guard let until = turnedOnUntil else { return }
        var state: [String: Any] = ["until": until, "at": turnedOnAt, "sawCall": sawCall]
        if let turnedOnFor { state["event"] = turnedOnFor }
        UserDefaults.standard.set(state, forKey: "meetingFocusState")
    }

    /// Into the Notification Log (Settings › About), and the diagnostics.
    private static func note(_ text: String) {
        Diag.event(text)
        NotificationLog.write(text)
    }

    /// The little "Brim Focus On ✓" notice Shortcuts posts each time one of
    /// them runs: not news, so Brim leaves it out.
    static func isOwnShortcutNotice(_ alert: NotchAlert) -> Bool {
        guard [onName, offName].contains(alert.title) else { return false }
        let sender = (alert.bundleID ?? "").lowercased() + " " + (alert.appName ?? "").lowercased()
        return sender.contains("shortcut")
    }

    // MARK: The shortcuts

    /// Looks up which of the two shortcuts exist.
    func refresh(then done: (() -> Void)? = nil) {
        if setup != .adding { setup = .checking }
        Self.shortcutNames { [weak self] names in
            guard let self else { return }
            let ready = names.contains(Self.onName) && names.contains(Self.offName)
            if ready {
                self.setup = .ready
            } else if self.setup != .adding {
                self.setup = .missing
            }
            done?()
        }
    }

    /// Makes the missing shortcuts and opens them in Shortcuts, one at a
    /// time, waiting for each to be added.
    func install() {
        setup = .adding
        Self.shortcutNames { [weak self] names in
            guard let self else { return }
            let missing = [(Self.onName, true), (Self.offName, false)].filter { !names.contains($0.0) }
            guard !missing.isEmpty else { self.setup = .ready; return }
            self.add(missing[...])
        }
    }

    private func add(_ queue: ArraySlice<(String, Bool)>) {
        guard let first = queue.first else {
            refresh()
            return
        }
        let (name, on) = first
        Task.detached {
            let result = Self.makeSignedShortcut(name: name, on: on)
            await MainActor.run {
                switch result {
                case .failure(let message):
                    self.setup = .failed(message)
                    Self.note("Meeting Focus: couldn't make \(name): \(message)")
                case .success(let file):
                    // Shortcuts shows the Add Shortcut sheet for it.
                    NSWorkspace.shared.open(file)
                    self.waitForAdd(name, then: queue.dropFirst(), started: Date())
                }
            }
        }
    }

    /// Checks every two seconds, for up to three minutes, until you've added it.
    private func waitForAdd(_ name: String, then rest: ArraySlice<(String, Bool)>, started: Date) {
        Self.shortcutNames { [weak self] names in
            guard let self else { return }
            if names.contains(name) {
                self.add(rest)
            } else if Date().timeIntervalSince(started) > 180 {
                self.setup = .missing
            } else {
                DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                    MainActor.assumeIsolated { self.waitForAdd(name, then: rest, started: started) }
                }
            }
        }
    }

    // MARK: Running /usr/bin/shortcuts

    private func run(_ name: String) {
        Task.detached {
            _ = Self.shortcuts(["run", name])
        }
    }

    /// The names of your shortcuts.
    private static func shortcutNames(_ done: @escaping @MainActor (Set<String>) -> Void) {
        Task.detached {
            let output = shortcuts(["list"]).output
            let names = Set(output.split(separator: "\n").map { $0.trimmingCharacters(in: .whitespaces) })
            await MainActor.run { done(names) }
        }
    }

    private enum Made {
        case success(URL)
        case failure(String)
    }

    /// A one-action shortcut, signed by macOS so the Shortcuts app accepts
    /// it: "Set Focus: Do Not Disturb On" (or Off).
    nonisolated private static func makeSignedShortcut(name: String, on: Bool) -> Made {
        let folder = FileManager.default.temporaryDirectory.appendingPathComponent("BrimShortcuts-\(UUID().uuidString)")
        try? FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        let unsigned = folder.appendingPathComponent("unsigned.shortcut")
        let signed = folder.appendingPathComponent("\(name).shortcut")
        let action: [String: Any] = [
            "WFWorkflowActionIdentifier": "is.workflow.actions.dnd.set",
            "WFWorkflowActionParameters": [
                "Enabled": on ? 1 : 0,
                "FocusModes": ["DisplayString": "Do Not Disturb",
                               "Identifier": "com.apple.donotdisturb.mode.default"],
            ] as [String: Any],
        ]
        let shortcut: [String: Any] = [
            "WFWorkflowActions": [action],
            "WFWorkflowClientVersion": "2607.0.2",
            "WFWorkflowMinimumClientVersion": 900,
            "WFWorkflowMinimumClientVersionString": "900",
            "WFWorkflowIcon": ["WFWorkflowIconStartColor": 3_679_049_983 as Int64,   // purple
                               "WFWorkflowIconGlyphNumber": 59_782 as Int64],       // moon
            "WFWorkflowImportQuestions": [Any](),
            "WFWorkflowTypes": [Any](),
            "WFQuickActionSurfaces": [Any](),
            "WFWorkflowInputContentItemClasses": [Any](),
            "WFWorkflowOutputContentItemClasses": [Any](),
            "WFWorkflowHasShortcutInputVariables": false,
            "WFWorkflowHasOutputFallback": false,
        ]
        do {
            let data = try PropertyListSerialization.data(fromPropertyList: shortcut, format: .binary, options: 0)
            try data.write(to: unsigned)
        } catch {
            return .failure("couldn't write the shortcut")
        }
        // Signed for this Mac's own use first; for anyone if that's refused.
        for mode in ["people-who-know-me", "anyone"] {
            let result = shortcuts(["sign", "-m", mode, "-i", unsigned.path, "-o", signed.path])
            if result.status == 0, FileManager.default.fileExists(atPath: signed.path) { return .success(signed) }
        }
        return .failure("macOS couldn't sign it")
    }

    @discardableResult
    nonisolated private static func shortcuts(_ arguments: [String]) -> (status: Int32, output: String) {
        let process = Process()
        process.executableURL = URL(fileURLWithPath: "/usr/bin/shortcuts")
        process.arguments = arguments
        let pipe = Pipe()
        process.standardOutput = pipe
        process.standardError = Pipe()
        do {
            try process.run()
        } catch {
            return (-1, "")
        }
        let data = pipe.fileHandleForReading.readDataToEndOfFile()
        process.waitUntilExit()
        return (process.terminationStatus, String(data: data, encoding: .utf8) ?? "")
    }
}
