import SwiftUI
import Combine
import AVFoundation
import Speech
import UIKit

@MainActor
struct VoicePanel: View {
    @Binding private var draft: String
    @StateObject private var controller: VoicePanelController
    @Environment(\.dismiss) private var dismiss
    @Environment(\.openURL) private var openURL

    init(draft: Binding<String>) {
        _draft = draft
        _controller = StateObject(wrappedValue: VoicePanelController())
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Color("BgChrome").ignoresSafeArea()
                ScrollView {
                    VStack(alignment: .leading, spacing: 18) {
                        introduction
                        transcriptCard
                        if let failure = controller.failure {
                            failureCard(failure)
                        }
                        dictationControl
                        if controller.canInsert {
                            insertionActions
                        }
                        privacyNote
                    }
                    .padding(.horizontal, 18)
                    .padding(.top, 14)
                    .padding(.bottom, 28)
                    .frame(maxWidth: 640)
                    .frame(maxWidth: .infinity)
                }
                .scrollDismissesKeyboard(.interactively)
            }
            .navigationTitle("Voice Input")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        controller.cancel()
                        dismiss()
                    }
                    .accessibilityIdentifier("voicePanel.cancelButton")
                }
            }
        }
        .presentationBackground(Color("BgChrome"))
        .presentationDetents([.medium, .large])
        .presentationDragIndicator(.visible)
        .accessibilityIdentifier("voicePanel.sheet")
        .onDisappear {
            controller.cancel()
        }
    }

    private var introduction: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(controller.heading)
                .font(.custom("CursorGothic-Bold", size: 24, relativeTo: .title2))
                .foregroundStyle(Color.primary)
            Text(controller.guidance)
                .font(.custom("CursorGothic-Regular", size: 15, relativeTo: .subheadline))
                .foregroundStyle(Color.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .accessibilityElement(children: .combine)
        .accessibilityIdentifier("voicePanel.introduction")
    }

    private var transcriptCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 10) {
                Text(controller.transcriptHeading)
                    .font(.custom("CursorGothic-Bold", size: 14, relativeTo: .subheadline))
                    .foregroundStyle(Color.primary)
                Spacer(minLength: 8)
                if controller.isListening {
                    HStack(spacing: 6) {
                        Circle()
                            .fill(Color.red)
                            .frame(width: 7, height: 7)
                            .accessibilityHidden(true)
                        Text("Listening")
                            .font(.custom("CursorGothic-Regular", size: 13, relativeTo: .footnote))
                            .foregroundStyle(Color.secondary)
                    }
                    .accessibilityElement(children: .combine)
                    .accessibilityLabel("Listening")
                }
            }
            transcriptBody
            Divider()
            VoicePanelWaveform(
                levels: controller.levelHistory,
                isActive: controller.isListening
            )
        }
        .padding(18)
        .background(
            Color("BgElevated"),
            in: RoundedRectangle(cornerRadius: 22, style: .continuous)
        )
        .overlay {
            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .stroke(Color.primary.opacity(0.08), lineWidth: 0.5)
        }
        .accessibilityIdentifier("voicePanel.transcriptCard")
    }

    @ViewBuilder
    private var transcriptBody: some View {
        if controller.isTranscriptEditable {
            if controller.transcript.isEmpty {
                Text(controller.emptyTranscriptText)
                    .font(.custom("CursorGothic-Regular", size: 17, relativeTo: .body))
                    .foregroundStyle(Color.secondary)
                    .frame(maxWidth: .infinity, minHeight: 128, alignment: .topLeading)
                    .fixedSize(horizontal: false, vertical: true)
                    .accessibilityIdentifier("voicePanel.emptyTranscript")
            } else {
                TextEditor(text: $controller.transcript)
                    .font(.custom("CursorGothic-Regular", size: 17, relativeTo: .body))
                    .foregroundStyle(Color.primary)
                    .scrollContentBackground(.hidden)
                    .frame(minHeight: 128)
                    .accessibilityLabel("Edit the transcript")
                    .accessibilityIdentifier("voicePanel.transcriptEditor")
            }
        } else {
            Text(controller.liveTranscriptText)
                .font(.custom("CursorGothic-Regular", size: 17, relativeTo: .body))
                .foregroundStyle(
                    controller.transcript.isEmpty ? Color.secondary : Color.primary
                )
                .frame(maxWidth: .infinity, minHeight: 128, alignment: .topLeading)
                .fixedSize(horizontal: false, vertical: true)
                .accessibilityLabel(controller.transcriptHeading)
                .accessibilityValue(controller.liveTranscriptText)
                .accessibilityIdentifier("voicePanel.liveTranscript")
        }
    }

    private func failureCard(_ failure: VoicePanelFailure) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: failure.offersSettings ? "mic.slash.fill" : "exclamationmark.triangle.fill")
                .font(.body)
                .foregroundStyle(Color.red)
                .frame(width: 22)
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 5) {
                Text(failure.title)
                    .font(.custom("CursorGothic-Bold", size: 15, relativeTo: .subheadline))
                    .foregroundStyle(Color.primary)
                Text(failure.message)
                    .font(.custom("CursorGothic-Regular", size: 14, relativeTo: .footnote))
                    .foregroundStyle(Color.secondary)
                    .fixedSize(horizontal: false, vertical: true)
                if failure.offersSettings {
                    Button("Open Settings") {
                        openSettings()
                    }
                    .font(.custom("CursorGothic-Bold", size: 14, relativeTo: .footnote))
                    .buttonStyle(.bordered)
                    .controlSize(.small)
                    .padding(.top, 2)
                    .accessibilityIdentifier("voicePanel.openSettingsButton")
                }
            }
            Spacer(minLength: 0)
        }
        .padding(14)
        .background(
            Color.red.opacity(0.10),
            in: RoundedRectangle(cornerRadius: 16, style: .continuous)
        )
        .overlay {
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .stroke(Color.red.opacity(0.22), lineWidth: 0.5)
        }
        .accessibilityIdentifier("voicePanel.error")
    }

    private var dictationControl: some View {
        VStack(spacing: 10) {
            Button {
                handleRecordButton()
            } label: {
                ZStack {
                    if controller.isListening {
                        Circle()
                            .stroke(Color.red.opacity(0.16), lineWidth: 8)
                            .frame(width: 82, height: 82)
                    }
                    Circle()
                        .fill(recordButtonBackground)
                        .frame(width: 64, height: 64)
                        .overlay {
                            Circle()
                                .stroke(Color.primary.opacity(0.08), lineWidth: 0.5)
                        }
                    if controller.isTransitioning {
                        ProgressView()
                            .tint(recordButtonForeground)
                            .accessibilityHidden(true)
                    } else {
                        Image(systemName: controller.isListening ? "stop.fill" : "mic.fill")
                            .font(.title2.weight(.semibold))
                            .foregroundStyle(recordButtonForeground)
                            .accessibilityHidden(true)
                    }
                }
                .frame(width: 86, height: 86)
                .contentShape(Circle())
            }
            .buttonStyle(.plain)
            .disabled(controller.isTransitioning)
            .opacity(controller.isTransitioning ? 0.78 : 1)
            .accessibilityLabel(controller.recordButtonAccessibilityLabel)
            .accessibilityHint(controller.recordButtonAccessibilityHint)
            .accessibilityIdentifier("voicePanel.recordButton")

            Text(controller.controlLabel)
                .font(.custom("CursorGothic-Bold", size: 15, relativeTo: .subheadline))
                .foregroundStyle(Color.primary)
                .multilineTextAlignment(.center)
                .accessibilityIdentifier("voicePanel.controlLabel")
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 4)
    }

    private var recordButtonBackground: Color {
        if controller.isListening {
            return Color.red
        }
        if controller.isTransitioning {
            return Color("BgElevated")
        }
        return Color.primary
    }

    private var recordButtonForeground: Color {
        if controller.isListening {
            return Color.white
        }
        if controller.isTransitioning {
            return Color.primary
        }
        return Color(uiColor: .systemBackground)
    }

    private var insertionActions: some View {
        VStack(spacing: 8) {
            Button {
                insertTranscript()
            } label: {
                Text("Insert Text")
                    .font(.custom("CursorGothic-Bold", size: 16, relativeTo: .body))
                    .foregroundStyle(Color(uiColor: .systemBackground))
                    .frame(maxWidth: .infinity, minHeight: 50)
                    .padding(.horizontal, 16)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .background(
                Color.primary,
                in: RoundedRectangle(cornerRadius: 16, style: .continuous)
            )
            .accessibilityHint("Adds the transcript to your draft and closes this panel.")
            .accessibilityIdentifier("voicePanel.insertButton")

            if controller.isTranscriptEditable {
                Button(role: .destructive) {
                    controller.clearTranscript()
                } label: {
                    Text("Clear Transcript")
                        .font(.custom("CursorGothic-Regular", size: 15, relativeTo: .subheadline))
                        .foregroundStyle(Color.red)
                        .frame(maxWidth: .infinity, minHeight: 44)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityIdentifier("voicePanel.clearButton")
            }
        }
    }

    private var privacyNote: some View {
        HStack(alignment: .top, spacing: 8) {
            Image(systemName: "lock.fill")
                .font(.footnote)
                .accessibilityHidden(true)
            Text("Speech recognition runs on this device. Audio stays here.")
                .font(.custom("CursorGothic-Regular", size: 13, relativeTo: .footnote))
                .fixedSize(horizontal: false, vertical: true)
        }
        .foregroundStyle(Color.secondary)
        .frame(maxWidth: .infinity, alignment: .center)
        .padding(.top, 2)
        .accessibilityElement(children: .combine)
        .accessibilityIdentifier("voicePanel.onDeviceNotice")
    }

    private func handleRecordButton() {
        if controller.isListening {
            controller.stopListening()
        } else {
            controller.start()
        }
    }

    private func insertTranscript() {
        guard let text = controller.textForInsertion else { return }
        draft = VoicePanelDraftText.appending(text, to: draft)
        controller.cancel()
        dismiss()
    }

    private func openSettings() {
        guard let url = URL(string: UIApplication.openSettingsURLString) else { return }
        openURL(url)
    }
}

private enum VoicePanelPhase: Equatable {
    case idle
    case requestingAccess
    case listening
    case finishing
    case ready
    case failed
}

private struct VoicePanelFailure: Equatable {
    let title: String
    let message: String
    let offersSettings: Bool
}

private enum VoicePanelMetrics {
    static let waveformBarCount = 19
    static let minimumWaveformLevel: CGFloat = 0.08
    static let stopFinalizationDelay: UInt64 = 1_200_000_000
}

@MainActor
private final class VoicePanelController: ObservableObject {
    @Published var transcript = ""
    @Published private(set) var phase: VoicePanelPhase = .idle
    @Published private(set) var failure: VoicePanelFailure?
    @Published private(set) var levelHistory = Array(
        repeating: VoicePanelMetrics.minimumWaveformLevel,
        count: VoicePanelMetrics.waveformBarCount
    )

    private let audioEngine = AVAudioEngine()
    private var recognizer: SFSpeechRecognizer?
    private var recognitionRequest: SFSpeechAudioBufferRecognitionRequest?
    private var recognitionTask: SFSpeechRecognitionTask?
    private var hasInstalledTap = false
    private var stopRequested = false
    private var sessionID = UUID()

    var isListening: Bool {
        phase == .listening
    }

    var isTransitioning: Bool {
        phase == .requestingAccess || phase == .finishing
    }

    private var isBusy: Bool {
        isTransitioning || isListening
    }

    var isTranscriptEditable: Bool {
        !isBusy
    }

    var canInsert: Bool {
        isTranscriptEditable && textForInsertion != nil
    }

    var textForInsertion: String? {
        guard !isBusy else { return nil }
        let trimmed = transcript.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed.isEmpty ? nil : trimmed
    }

    var heading: String {
        switch phase {
        case .idle:
            return "Ready when you are"
        case .requestingAccess:
            return "Requesting access"
        case .listening:
            return "Listening…"
        case .finishing:
            return "Finishing…"
        case .ready:
            return "Transcript ready"
        case .failed:
            return textForInsertion == nil ? "Dictation unavailable" : "Partial transcript"
        }
    }

    var guidance: String {
        switch phase {
        case .idle:
            return "Tap the microphone and speak. Review your words before adding them to the draft."
        case .requestingAccess:
            return "Allow Speech Recognition and microphone access to dictate."
        case .listening:
            return "Speak naturally, then tap stop when you’re finished."
        case .finishing:
            return "Finalizing your transcript on this device."
        case .ready:
            return "Edit anything that needs correction, then insert it into your draft."
        case .failed:
            return textForInsertion == nil
                ? "Check the message below, then try again."
                : "You can edit and insert what was captured, or try again."
        }
    }

    var transcriptHeading: String {
        if isTranscriptEditable && !transcript.isEmpty {
            return "Edit the transcript"
        }
        return "Live transcript"
    }

    var emptyTranscriptText: String {
        switch phase {
        case .requestingAccess:
            return "Waiting for permission to use the microphone."
        case .listening:
            return "Start speaking…"
        case .finishing:
            return "Finishing the transcript…"
        default:
            return "No speech transcribed yet"
        }
    }

    var liveTranscriptText: String {
        transcript.isEmpty ? emptyTranscriptText : transcript
    }

    var controlLabel: String {
        switch phase {
        case .idle:
            return "Start Listening"
        case .requestingAccess:
            return "Requesting Access"
        case .listening:
            return "Stop Listening"
        case .finishing:
            return "Finishing…"
        case .ready:
            return transcript.isEmpty ? "Start Listening" : "Record Again"
        case .failed:
            return transcript.isEmpty ? "Try Again" : "Record Again"
        }
    }

    var recordButtonAccessibilityLabel: String {
        switch phase {
        case .idle:
            return "Start listening"
        case .requestingAccess:
            return "Requesting speech recognition access"
        case .listening:
            return "Stop listening"
        case .finishing:
            return "Finishing transcript"
        case .ready:
            return transcript.isEmpty ? "Start listening" : "Record again"
        case .failed:
            return transcript.isEmpty ? "Try again" : "Record again"
        }
    }

    var recordButtonAccessibilityHint: String {
        if isListening {
            return "Stops recording and prepares the transcript for review."
        }
        if isTransitioning {
            return "Please wait."
        }
        if !transcript.isEmpty {
            return "Starts a new on-device recording and replaces the current transcript."
        }
        return "Starts on-device speech recognition."
    }

    func start() {
        guard !isBusy else { return }
        cleanupAudioAndRecognition()
        let session = UUID()
        sessionID = session
        stopRequested = false
        transcript = ""
        failure = nil
        resetLevelHistory()
        phase = .requestingAccess

        Task { @MainActor [weak self] in
            let speechStatus = await VoicePanelPermission.speechAuthorization()
            guard let self = self, self.sessionID == session else { return }
            guard speechStatus == .authorized else {
                self.handleSpeechAuthorization(speechStatus)
                return
            }

            let microphoneGranted = await VoicePanelPermission.microphoneAccess()
            guard self.sessionID == session else { return }
            guard microphoneGranted else {
                self.fail(
                    title: "Microphone Access Needed",
                    message: "Allow microphone access in Settings to dictate. Audio is never sent off this device.",
                    offersSettings: true
                )
                return
            }
            self.beginOnDeviceRecognition(for: session)
        }
    }

    func stopListening() {
        guard phase == .listening else { return }
        let session = sessionID
        stopRequested = true
        phase = .finishing
        detachAudio()
        recognitionRequest?.endAudio()

        Task { @MainActor [weak self] in
            try? await Task.sleep(nanoseconds: VoicePanelMetrics.stopFinalizationDelay)
            guard let self = self,
                  !Task.isCancelled,
                  self.sessionID == session,
                  self.phase == .finishing else { return }
            self.completeRecognition(errorMessage: nil)
        }
    }

    func clearTranscript() {
        guard !isBusy else { return }
        transcript = ""
        failure = nil
        if phase == .ready || phase == .failed {
            phase = .idle
        }
    }

    func cancel() {
        sessionID = UUID()
        stopRequested = false
        cleanupAudioAndRecognition()
        transcript = ""
        failure = nil
        resetLevelHistory()
        phase = .idle
    }

    private func handleSpeechAuthorization(_ status: SFSpeechRecognizerAuthorizationStatus) {
        switch status {
        case .authorized:
            return
        case .denied:
            fail(
                title: "Speech Recognition Access Needed",
                message: "Allow Speech Recognition in Settings to dictate with on-device recognition.",
                offersSettings: true
            )
        case .restricted:
            fail(
                title: "Speech Recognition Restricted",
                message: "Speech Recognition is restricted on this device, so dictation cannot start.",
                offersSettings: false
            )
        case .notDetermined:
            fail(
                title: "Speech Recognition Access Needed",
                message: "Speech Recognition permission was not granted. Try again when you’re ready to allow access.",
                offersSettings: true
            )
        @unknown default:
            fail(
                title: "Speech Recognition Unavailable",
                message: "Speech Recognition is unavailable on this device right now.",
                offersSettings: false
            )
        }
    }

    private func beginOnDeviceRecognition(for session: UUID) {
        guard sessionID == session, phase == .requestingAccess else { return }
        guard let recognizer = SFSpeechRecognizer(locale: Locale.current) else {
            fail(
                title: "Speech Recognizer Unavailable",
                message: "Apple Speech could not create an on-device recognizer for the current language.",
                offersSettings: false
            )
            return
        }
        guard recognizer.supportsOnDeviceRecognition else {
            fail(
                title: "On-Device Recognition Unsupported",
                message: "This device or language does not support on-device speech recognition. Audio is never sent off this device for transcription.",
                offersSettings: false
            )
            return
        }
        guard recognizer.isAvailable else {
            fail(
                title: "Speech Recognition Unavailable",
                message: "On-device speech recognition is not available right now. Try again in a moment.",
                offersSettings: false
            )
            return
        }

        do {
            let audioSession = AVAudioSession.sharedInstance()
            try audioSession.setCategory(.record, mode: .default, options: [])
            try audioSession.setActive(true, options: [])

            let inputNode = audioEngine.inputNode
            let format = inputNode.outputFormat(forBus: 0)
            guard format.sampleRate > 0, format.channelCount > 0 else {
                throw VoicePanelSetupError.noMicrophoneInput
            }

            let recognitionRequest = SFSpeechAudioBufferRecognitionRequest()
            recognitionRequest.shouldReportPartialResults = true
            recognitionRequest.requiresOnDeviceRecognition = true
            recognitionRequest.taskHint = .dictation
            recognitionRequest.addsPunctuation = true
            self.recognizer = recognizer
            self.recognitionRequest = recognitionRequest

            inputNode.installTap(
                onBus: 0,
                bufferSize: 1_024,
                format: format
            ) { [weak self] buffer, _ in
                recognitionRequest.append(buffer)
                let level = VoicePanelAudioLevel.normalized(from: buffer)
                Task { @MainActor [weak self] in
                    self?.appendInputLevel(level, for: session)
                }
            }
            hasInstalledTap = true

            let task = recognizer.recognitionTask(with: recognitionRequest) { [weak self] result, error in
                let updatedTranscript = result?.bestTranscription.formattedString
                let isFinal = result?.isFinal ?? false
                let errorMessage = error.map(VoicePanelErrorMessage.text(for:))
                Task { @MainActor [weak self] in
                    self?.handleRecognition(
                        updatedTranscript: updatedTranscript,
                        isFinal: isFinal,
                        errorMessage: errorMessage,
                        for: session
                    )
                }
            }
            self.recognitionTask = task
            phase = .listening

            audioEngine.prepare()
            try audioEngine.start()
        } catch {
            let detail = (error as? LocalizedError)?.errorDescription ?? error.localizedDescription
            fail(
                title: "Microphone Unavailable",
                message: "The microphone could not start. \(detail)",
                offersSettings: false
            )
        }
    }

    private func handleRecognition(
        updatedTranscript: String?,
        isFinal: Bool,
        errorMessage: String?,
        for session: UUID
    ) {
        guard sessionID == session else { return }
        if let updatedTranscript = updatedTranscript {
            transcript = updatedTranscript
        }

        if isFinal {
            guard phase == .listening || phase == .finishing else { return }
            completeRecognition(errorMessage: nil)
            return
        }

        if let errorMessage = errorMessage {
            guard phase == .listening || phase == .finishing else { return }
            if stopRequested || phase == .finishing {
                completeRecognition(errorMessage: nil)
            } else {
                fail(
                    title: "Couldn’t Finish Transcription",
                    message: errorMessage,
                    offersSettings: false
                )
            }
        }
    }

    private func completeRecognition(errorMessage: String?) {
        sessionID = UUID()
        stopRequested = false
        cleanupAudioAndRecognition()

        let trimmed = transcript.trimmingCharacters(in: .whitespacesAndNewlines)
        if trimmed.isEmpty {
            transcript = ""
            phase = .failed
            failure = VoicePanelFailure(
                title: "No Speech Recognized",
                message: errorMessage ?? "Try again and speak a little closer to the microphone.",
                offersSettings: false
            )
        } else {
            transcript = trimmed
            phase = .ready
            failure = nil
        }
    }

    private func fail(title: String, message: String, offersSettings: Bool) {
        sessionID = UUID()
        stopRequested = false
        cleanupAudioAndRecognition()
        failure = VoicePanelFailure(
            title: title,
            message: message,
            offersSettings: offersSettings
        )
        phase = .failed
    }

    private func cleanupAudioAndRecognition() {
        detachAudio()
        recognitionRequest?.endAudio()
        recognitionTask?.cancel()
        recognitionTask = nil
        recognitionRequest = nil
        recognizer = nil
    }

    private func detachAudio() {
        if audioEngine.isRunning {
            audioEngine.stop()
        }
        if hasInstalledTap {
            audioEngine.inputNode.removeTap(onBus: 0)
            hasInstalledTap = false
        }
        audioEngine.reset()
        try? AVAudioSession.sharedInstance().setActive(
            false,
            options: .notifyOthersOnDeactivation
        )
    }

    private func appendInputLevel(_ level: CGFloat, for session: UUID) {
        guard sessionID == session, phase == .listening else { return }
        var updated = levelHistory
        if !updated.isEmpty {
            updated.removeFirst()
        }
        updated.append(level)
        levelHistory = updated
    }

    private func resetLevelHistory() {
        levelHistory = Array(
            repeating: VoicePanelMetrics.minimumWaveformLevel,
            count: VoicePanelMetrics.waveformBarCount
        )
    }
}

private enum VoicePanelPermission {
    static func speechAuthorization() async -> SFSpeechRecognizerAuthorizationStatus {
        await withCheckedContinuation { continuation in
            SFSpeechRecognizer.requestAuthorization { status in
                continuation.resume(returning: status)
            }
        }
    }

    static func microphoneAccess() async -> Bool {
        await withCheckedContinuation { continuation in
            AVAudioSession.sharedInstance().requestRecordPermission { granted in
                continuation.resume(returning: granted)
            }
        }
    }
}

private enum VoicePanelSetupError: LocalizedError {
    case noMicrophoneInput

    var errorDescription: String? {
        switch self {
        case .noMicrophoneInput:
            return "No microphone input is available on this device."
        }
    }
}

private enum VoicePanelAudioLevel {
    static func normalized(from buffer: AVAudioPCMBuffer) -> CGFloat {
        guard let channelData = buffer.floatChannelData else {
            return VoicePanelMetrics.minimumWaveformLevel
        }
        let frameCount = Int(buffer.frameLength)
        guard frameCount > 0 else {
            return VoicePanelMetrics.minimumWaveformLevel
        }

        let samples = channelData[0]
        var sum: Float = 0
        for index in 0..<frameCount {
            let sample = samples[index]
            sum += sample * sample
        }
        let rootMeanSquare = sqrt(sum / Float(frameCount))
        let decibels = 20 * log10(max(rootMeanSquare, 0.000_001))
        let normalized = (decibels + 50) / 50
        return max(
            VoicePanelMetrics.minimumWaveformLevel,
            min(1, CGFloat(normalized))
        )
    }
}

private enum VoicePanelErrorMessage {
    static func text(for error: Error) -> String {
        let nsError = error as NSError
        if nsError.domain == "kAFAssistantErrorDomain" {
            switch nsError.code {
            case 203:
                return "Speech recognition couldn’t understand the audio. Try speaking again."
            case 216, 301:
                return "Speech recognition was canceled."
            case 1101:
                return "Speech recognition is temporarily unavailable. Try again in a moment."
            case 1107:
                return "Speech recognition reached its limit. Try again."
            case 1110, 1700:
                return "No speech was recognized. Speak clearly and try again."
            default:
                break
            }
        }

        let description = nsError.localizedDescription
            .trimmingCharacters(in: .whitespacesAndNewlines)
        return description.isEmpty
            ? "Speech recognition stopped unexpectedly. Try again."
            : description
    }
}

private enum VoicePanelDraftText {
    static func appending(_ transcript: String, to draft: String) -> String {
        let cleaned = transcript.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !cleaned.isEmpty else { return draft }
        guard !draft.isEmpty else { return cleaned }
        if draft.last?.isWhitespace == true {
            return draft + cleaned
        }
        return draft + " " + cleaned
    }
}

private struct VoicePanelWaveform: View {
    let levels: [CGFloat]
    let isActive: Bool

    var body: some View {
        HStack(alignment: .center, spacing: 4) {
            ForEach(Array(levels.enumerated()), id: \.offset) { entry in
                RoundedRectangle(cornerRadius: 2, style: .continuous)
                    .fill(
                        isActive
                            ? Color.primary.opacity(0.82)
                            : Color.secondary.opacity(0.35)
                    )
                    .frame(width: 3.5, height: barHeight(for: entry.element))
            }
        }
        .frame(maxWidth: .infinity, minHeight: 40)
        .animation(.easeOut(duration: 0.12), value: levels)
        .accessibilityHidden(true)
    }

    private func barHeight(for level: CGFloat) -> CGFloat {
        max(6, min(40, level * 40))
    }
}
