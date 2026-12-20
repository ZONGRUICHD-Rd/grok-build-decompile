import SwiftUI
import Foundation

@MainActor
struct AgentDetails: View {
    let title: String
    let messages: [String]

    @Binding private var plan: String
    @Binding private var followups: [String]

    @State private var isEditingPlan = false
    @State private var followupDraft = ""
    @State private var messageQuery = ""
    @State private var selectedMessage: AgentDetailsMessage?
    @FocusState private var planEditorFocused: Bool

    init(
        title: String,
        messages: [String],
        plan: Binding<String>,
        followups: Binding<[String]>
    ) {
        self.title = title
        self.messages = messages
        self._plan = plan
        self._followups = followups
    }

    private var tasks: [AgentDetailsPlanTask] {
        AgentDetailsPlanParser.tasks(from: plan)
    }

    private var messageItems: [AgentDetailsMessage] {
        let query = messageQuery.trimmingCharacters(in: .whitespacesAndNewlines)
        return messages.enumerated().compactMap { index, text in
            guard query.isEmpty || text.localizedCaseInsensitiveContains(query) else {
                return nil
            }
            return AgentDetailsMessage(id: index, text: text)
        }
    }

    private var trimmedFollowup: String {
        followupDraft.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private var canAddFollowup: Bool {
        !trimmedFollowup.isEmpty
    }

    var body: some View {
        let planTasks = tasks

        ScrollView {
            LazyVStack(alignment: .leading, spacing: 24) {
                infoCard(tasks: planTasks)
                planSection(tasks: planTasks)
                followupsSection
                messagesSection(items: messageItems)
                Label(
                    "Local preview · Nothing is sent to a computer",
                    systemImage: "iphone"
                )
                .font(.caption)
                .foregroundStyle(Color("IconSecondary"))
                .frame(maxWidth: .infinity, alignment: .center)
                .multilineTextAlignment(.center)
            }
            .padding(.horizontal, 18)
            .padding(.vertical, 16)
            .frame(maxWidth: 760)
            .frame(maxWidth: .infinity)
        }
        .background(Color("BgChrome").ignoresSafeArea())
        .scrollDismissesKeyboard(.interactively)
        .navigationTitle(title.isEmpty ? "Agent" : title)
        .navigationBarTitleDisplayMode(.inline)
        .onChange(of: isEditingPlan) { _, editing in
            planEditorFocused = editing
        }
        .sheet(item: $selectedMessage) { message in
            AgentDetailsMessageSheet(
                message: message.text,
                index: message.id,
                total: messages.count
            )
        }
    }

    private func infoCard(tasks: [AgentDetailsPlanTask]) -> some View {
        let completedCount = tasks.reduce(0) { count, task in
            count + (task.isCompleted ? 1 : 0)
        }
        let columns = [
            GridItem(.adaptive(minimum: 132), spacing: 10, alignment: .top)
        ]

        return VStack(alignment: .leading, spacing: 16) {
            Text("Info")
                .font(.headline)

            HStack(alignment: .center, spacing: 14) {
                ZStack {
                    RoundedRectangle(cornerRadius: 15, style: .continuous)
                        .fill(Color("BgChrome"))
                    Image(systemName: "sparkles")
                        .font(.title3.weight(.semibold))
                        .foregroundStyle(Color("IconPrimary"))
                }
                .frame(width: 50, height: 50)
                .accessibilityHidden(true)

                VStack(alignment: .leading, spacing: 3) {
                    Text(title.isEmpty ? "Agent" : title)
                        .font(.title3.weight(.semibold))
                        .foregroundStyle(.primary)
                        .fixedSize(horizontal: false, vertical: true)
                    Text("Local preview")
                        .font(.caption)
                        .foregroundStyle(Color("IconSecondary"))
                }
                Spacer(minLength: 0)
            }

            LazyVGrid(columns: columns, spacing: 10) {
                AgentDetailsMetricTile(
                    label: "Messages",
                    value: String(messages.count),
                    systemImage: "bubble.left.and.bubble.right"
                )
                AgentDetailsMetricTile(
                    label: "To-dos",
                    value: String(tasks.count),
                    systemImage: "checklist"
                )
                AgentDetailsMetricTile(
                    label: "Done",
                    value: String(completedCount),
                    systemImage: "checkmark.circle"
                )
                AgentDetailsMetricTile(
                    label: "Queued",
                    value: String(followups.count),
                    systemImage: "clock"
                )
            }
        }
        .padding(18)
        .background(
            Color("BgElevated"),
            in: RoundedRectangle(cornerRadius: 20, style: .continuous)
        )
        .overlay {
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .strokeBorder(Color("BgTertiary"), lineWidth: 1)
        }
        .accessibilityElement(children: .contain)
        .accessibilityIdentifier("agentDetails.info")
    }

    private func planSection(tasks: [AgentDetailsPlanTask]) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .center, spacing: 12) {
                Text("Plan")
                    .font(.title3.weight(.semibold))
                Spacer(minLength: 0)
                Button {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        isEditingPlan.toggle()
                    }
                } label: {
                    Text(isEditingPlan ? "Done" : "Edit")
                        .font(.subheadline.weight(.semibold))
                        .padding(.horizontal, 13)
                        .frame(minHeight: 36)
                        .foregroundStyle(Color("IconPrimary"))
                        .background(Color("BgElevated"), in: Capsule())
                        .overlay {
                            Capsule()
                                .strokeBorder(Color("BgTertiary"), lineWidth: 1)
                        }
                }
                .buttonStyle(.plain)
                .accessibilityIdentifier("agentDetails.plan.edit")
            }

            if isEditingPlan {
                ZStack(alignment: .topLeading) {
                    if plan.isEmpty {
                        Text("Plan, ask, build...")
                            .font(.body)
                            .foregroundStyle(Color("IconTertiary"))
                            .padding(.horizontal, 5)
                            .padding(.vertical, 9)
                            .allowsHitTesting(false)
                    }

                    TextEditor(text: $plan)
                        .font(.body)
                        .foregroundStyle(.primary)
                        .scrollContentBackground(.hidden)
                        .focused($planEditorFocused)
                        .frame(minHeight: 168)
                        .accessibilityIdentifier("agentDetails.plan.editor")
                }
                .padding(10)
                .background(
                    Color("BgElevated"),
                    in: RoundedRectangle(cornerRadius: 16, style: .continuous)
                )
                .overlay {
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .strokeBorder(Color("BgTertiary"), lineWidth: 1)
                }
            } else if plan.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                AgentDetailsEmptyRow(
                    systemImage: "list.bullet.rectangle",
                    title: "No Plan Yet",
                    detail: "Tap Edit to write a plan. Each plan line becomes a to-do."
                )
                .accessibilityIdentifier("agentDetails.plan.empty")
            } else {
                Text(plan)
                    .font(.body)
                    .foregroundStyle(.primary)
                    .textSelection(.enabled)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(15)
                    .background(
                        Color("BgElevated"),
                        in: RoundedRectangle(cornerRadius: 16, style: .continuous)
                    )
                    .overlay {
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .strokeBorder(Color("BgTertiary"), lineWidth: 1)
                    }
                    .accessibilityIdentifier("agentDetails.plan.content")
            }

            todoCard(tasks: tasks)
        }
    }

    private func todoCard(tasks: [AgentDetailsPlanTask]) -> some View {
        let completedCount = tasks.reduce(0) { count, task in
            count + (task.isCompleted ? 1 : 0)
        }

        return VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .firstTextBaseline, spacing: 10) {
                Text("To-dos")
                    .font(.headline)
                Spacer(minLength: 0)
                if !tasks.isEmpty {
                    Text("\(completedCount) / \(tasks.count)")
                        .font(.caption.weight(.semibold))
                        .monospacedDigit()
                        .foregroundStyle(Color("IconSecondary"))
                }
            }

            if tasks.isEmpty {
                AgentDetailsEmptyRow(
                    systemImage: "checklist",
                    title: "No To-dos Yet",
                    detail: "Add steps to your plan to build a task list."
                )
            } else {
                VStack(spacing: 0) {
                    ForEach(tasks) { task in
                        Button {
                            plan = AgentDetailsPlanParser.toggling(
                                lineIndex: task.lineIndex,
                                in: plan
                            )
                        } label: {
                            HStack(alignment: .top, spacing: 12) {
                                Image(
                                    systemName: task.isCompleted
                                        ? "checkmark.circle.fill"
                                        : "circle"
                                )
                                .font(.title3)
                                .foregroundStyle(
                                    task.isCompleted
                                        ? Color("IconPrimary")
                                        : Color("IconTertiary")
                                )
                                .frame(width: 24, alignment: .center)
                                .accessibilityHidden(true)

                                Text(task.text)
                                    .font(.body)
                                    .foregroundStyle(
                                        task.isCompleted
                                            ? Color("IconSecondary")
                                            : Color.primary
                                    )
                                    .strikethrough(
                                        task.isCompleted,
                                        color: Color("IconTertiary")
                                    )
                                    .multilineTextAlignment(.leading)
                                    .fixedSize(horizontal: false, vertical: true)
                                Spacer(minLength: 0)
                            }
                            .padding(.vertical, 11)
                            .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)
                        .accessibilityLabel(task.text)
                        .accessibilityValue(task.isCompleted ? "Done" : "Open")
                        .accessibilityHint(
                            task.isCompleted
                                ? "Marks this to-do as open"
                                : "Marks this to-do as done"
                        )
                        .accessibilityIdentifier(
                            "agentDetails.todo.\(task.lineIndex)"
                        )

                        if task.id != tasks.last?.id {
                            Divider()
                                .overlay(Color("BgTertiary"))
                        }
                    }
                }
                .padding(.horizontal, 14)
                .background(
                    Color("BgChrome"),
                    in: RoundedRectangle(cornerRadius: 14, style: .continuous)
                )
                .accessibilityIdentifier("agentDetails.todos")
            }
        }
        .padding(16)
        .background(
            Color("BgElevated"),
            in: RoundedRectangle(cornerRadius: 18, style: .continuous)
        )
        .overlay {
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .strokeBorder(Color("BgTertiary"), lineWidth: 1)
        }
    }

    private var followupsSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .firstTextBaseline, spacing: 10) {
                Text("Pending Follow-ups")
                    .font(.title3.weight(.semibold))
                Spacer(minLength: 0)
                Text("\(followups.count)")
                    .font(.caption.weight(.semibold))
                    .monospacedDigit()
                    .foregroundStyle(Color("IconSecondary"))
                    .padding(.horizontal, 9)
                    .padding(.vertical, 4)
                    .background(Color("BgTertiary"), in: Capsule())
            }

            VStack(alignment: .leading, spacing: 12) {
                ViewThatFits(in: .horizontal) {
                    HStack(alignment: .bottom, spacing: 10) {
                        followupField
                        addFollowupButton
                    }

                    VStack(alignment: .leading, spacing: 10) {
                        followupField
                        addFollowupButton
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                }

                if followups.isEmpty {
                    AgentDetailsEmptyRow(
                        systemImage: "text.bubble",
                        title: "No Pending Follow-ups",
                        detail: "Add a message to keep it queued with this agent."
                    )
                    .accessibilityIdentifier("agentDetails.followups.empty")
                } else {
                    VStack(spacing: 10) {
                        ForEach(followups.indices, id: \.self) { index in
                            AgentDetailsFollowupRow(
                                text: followups[index],
                                onRemove: {
                                    removeFollowup(at: index)
                                }
                            )
                            .accessibilityIdentifier(
                                "agentDetails.followup.\(index)"
                            )
                        }
                    }
                    .accessibilityIdentifier("agentDetails.followups.list")
                }
            }
            .padding(16)
            .background(
                Color("BgElevated"),
                in: RoundedRectangle(cornerRadius: 18, style: .continuous)
            )
            .overlay {
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .strokeBorder(Color("BgTertiary"), lineWidth: 1)
            }
        }
    }

    private var followupField: some View {
        TextField(
            "Add a follow-up...",
            text: $followupDraft,
            axis: .vertical
        )
        .font(.body)
        .lineLimit(1...4)
        .submitLabel(.done)
        .onSubmit(addFollowup)
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .frame(minHeight: 44)
        .background(
            Color("BgChrome"),
            in: RoundedRectangle(cornerRadius: 14, style: .continuous)
        )
        .overlay {
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .strokeBorder(Color("BgTertiary"), lineWidth: 1)
        }
        .accessibilityIdentifier("agentDetails.followups.field")
    }

    private var addFollowupButton: some View {
        Button(action: addFollowup) {
            Label("Add", systemImage: "plus")
                .font(.subheadline.weight(.semibold))
                .frame(minHeight: 44)
        }
        .buttonStyle(.borderedProminent)
        .tint(.primary)
        .disabled(!canAddFollowup)
        .accessibilityLabel("Add follow-up")
        .accessibilityIdentifier("agentDetails.followups.add")
    }

    private func messagesSection(items: [AgentDetailsMessage]) -> some View {
        let query = messageQuery.trimmingCharacters(in: .whitespacesAndNewlines)

        return VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .firstTextBaseline, spacing: 10) {
                Text("Messages")
                    .font(.title3.weight(.semibold))
                Spacer(minLength: 0)
                Text("\(messages.count)")
                    .font(.caption.weight(.semibold))
                    .monospacedDigit()
                    .foregroundStyle(Color("IconSecondary"))
                    .padding(.horizontal, 9)
                    .padding(.vertical, 4)
                    .background(Color("BgTertiary"), in: Capsule())
            }

            HStack(spacing: 10) {
                Image(systemName: "magnifyingglass")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(Color("IconSecondary"))
                    .accessibilityHidden(true)

                TextField("Search messages", text: $messageQuery)
                    .font(.body)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .submitLabel(.search)

                if !messageQuery.isEmpty {
                    Button {
                        messageQuery = ""
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .font(.body)
                            .foregroundStyle(Color("IconTertiary"))
                            .frame(width: 36, height: 36)
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Clear search")
                }
            }
            .padding(.leading, 12)
            .padding(.trailing, 6)
            .frame(minHeight: 44)
            .background(
                Color("BgElevated"),
                in: RoundedRectangle(cornerRadius: 14, style: .continuous)
            )
            .overlay {
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .strokeBorder(Color("BgTertiary"), lineWidth: 1)
            }
            .accessibilityIdentifier("agentDetails.messages.search")

            if messages.isEmpty {
                AgentDetailsEmptyRow(
                    systemImage: "bubble.left",
                    title: "No Messages",
                    detail: "Messages from this agent will appear here."
                )
                .accessibilityIdentifier("agentDetails.messages.empty")
            } else if items.isEmpty {
                AgentDetailsEmptyRow(
                    systemImage: "magnifyingglass",
                    title: "No Results",
                    detail: query.isEmpty
                        ? "No messages to show."
                        : "No messages match your search."
                )
                .accessibilityIdentifier("agentDetails.messages.noResults")
            } else {
                LazyVStack(spacing: 10) {
                    ForEach(items) { message in
                        Button {
                            selectedMessage = message
                        } label: {
                            AgentDetailsMessageRow(
                                message: message,
                                total: messages.count
                            )
                        }
                        .buttonStyle(.plain)
                        .accessibilityLabel(
                            "Message \(message.id + 1): \(message.text)"
                        )
                        .accessibilityHint("Opens Select Text")
                        .accessibilityIdentifier(
                            "agentDetails.message.\(message.id)"
                        )
                    }
                }
                .accessibilityIdentifier("agentDetails.messages.list")
            }
        }
    }

    private func addFollowup() {
        let text = trimmedFollowup
        guard !text.isEmpty else { return }
        var updated = followups
        updated.append(text)
        followups = updated
        followupDraft = ""
    }

    private func removeFollowup(at index: Int) {
        guard followups.indices.contains(index) else { return }
        var updated = followups
        updated.remove(at: index)
        followups = updated
    }
}

private struct AgentDetailsMessage: Identifiable, Hashable {
    let id: Int
    let text: String
}

private struct AgentDetailsMetricTile: View {
    let label: String
    let value: String
    let systemImage: String

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Image(systemName: systemImage)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(Color("IconSecondary"))
                .accessibilityHidden(true)
            Text(value)
                .font(.title3.weight(.semibold))
                .monospacedDigit()
                .foregroundStyle(.primary)
            Text(label)
                .font(.caption)
                .foregroundStyle(Color("IconSecondary"))
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(12)
        .background(
            Color("BgChrome"),
            in: RoundedRectangle(cornerRadius: 14, style: .continuous)
        )
        .accessibilityElement(children: .combine)
    }
}

private struct AgentDetailsEmptyRow: View {
    let systemImage: String
    let title: String
    let detail: String

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: systemImage)
                .font(.title3)
                .foregroundStyle(Color("IconTertiary"))
                .frame(width: 28)
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.primary)
                    .fixedSize(horizontal: false, vertical: true)
                Text(detail)
                    .font(.footnote)
                    .foregroundStyle(Color("IconSecondary"))
                    .fixedSize(horizontal: false, vertical: true)
            }
            Spacer(minLength: 0)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            Color("BgChrome"),
            in: RoundedRectangle(cornerRadius: 14, style: .continuous)
        )
    }
}

private struct AgentDetailsFollowupRow: View {
    let text: String
    let onRemove: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .top, spacing: 10) {
                Text(text)
                    .font(.body)
                    .foregroundStyle(.primary)
                    .textSelection(.enabled)
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
                Spacer(minLength: 0)
                Button(action: onRemove) {
                    Image(systemName: "trash")
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(Color("IconSecondary"))
                        .frame(width: 44, height: 44)
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Remove follow-up")
            }

            HStack(spacing: 6) {
                Image(systemName: "clock")
                    .font(.caption2.weight(.semibold))
                    .accessibilityHidden(true)
                Text("Queued")
                    .font(.caption.weight(.semibold))
            }
            .foregroundStyle(Color("IconSecondary"))
        }
        .padding(.leading, 14)
        .padding(.trailing, 6)
        .padding(.vertical, 8)
        .background(
            Color("BgChrome"),
            in: RoundedRectangle(cornerRadius: 14, style: .continuous)
        )
    }
}

private struct AgentDetailsMessageRow: View {
    let message: AgentDetailsMessage
    let total: Int

    var body: some View {
        VStack(alignment: .leading, spacing: 9) {
            HStack(alignment: .firstTextBaseline, spacing: 10) {
                Text("Message \(message.id + 1)")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(Color("IconSecondary"))
                Spacer(minLength: 0)
                Text("of \(total)")
                    .font(.caption)
                    .foregroundStyle(Color("IconTertiary"))
            }

            Text(message.text.isEmpty ? "Empty message" : message.text)
                .font(.body)
                .foregroundStyle(
                    message.text.isEmpty
                        ? Color("IconTertiary")
                        : Color.primary
                )
                .lineLimit(4)
                .multilineTextAlignment(.leading)
                .frame(maxWidth: .infinity, alignment: .leading)

            HStack(spacing: 6) {
                Image(systemName: "text.cursor")
                    .font(.caption)
                    .accessibilityHidden(true)
                Text("Select Text")
                    .font(.caption.weight(.semibold))
                Spacer(minLength: 0)
                Image(systemName: "chevron.right")
                    .font(.caption2.weight(.semibold))
                    .accessibilityHidden(true)
            }
            .foregroundStyle(Color("IconSecondary"))
        }
        .padding(15)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            Color("BgElevated"),
            in: RoundedRectangle(cornerRadius: 16, style: .continuous)
        )
        .overlay {
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .strokeBorder(Color("BgTertiary"), lineWidth: 1)
        }
        .contentShape(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
        )
    }
}

private struct AgentDetailsMessageSheet: View {
    @Environment(\.dismiss) private var dismiss

    let message: String
    let index: Int
    let total: Int

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 12) {
                    Text("Message \(index + 1) of \(total)")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color("IconSecondary"))

                    Text(message.isEmpty ? "Empty message" : message)
                        .font(.body)
                        .foregroundStyle(.primary)
                        .textSelection(.enabled)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(20)
                .frame(maxWidth: 760)
                .frame(maxWidth: .infinity)
            }
            .background(Color("BgChrome").ignoresSafeArea())
            .navigationTitle("Select Text")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") {
                        dismiss()
                    }
                    .accessibilityIdentifier("agentDetails.selectText.done")
                }
            }
        }
        .presentationDetents([.medium, .large])
        .presentationDragIndicator(.visible)
        .accessibilityIdentifier("agentDetails.selectText.sheet")
    }
}

private struct AgentDetailsPlanTask: Identifiable, Equatable {
    let id: Int
    let lineIndex: Int
    let text: String
    let isCompleted: Bool
}

private struct AgentDetailsParsedPlanLine {
    let indent: String
    let marker: String
    let isCompleted: Bool
    let text: String
}

private enum AgentDetailsPlanParser {
    static func tasks(from plan: String) -> [AgentDetailsPlanTask] {
        plan.components(separatedBy: "\n")
            .enumerated()
            .compactMap { lineIndex, line in
                guard let parsed = parse(line) else { return nil }
                return AgentDetailsPlanTask(
                    id: lineIndex,
                    lineIndex: lineIndex,
                    text: parsed.text,
                    isCompleted: parsed.isCompleted
                )
            }
    }

    static func toggling(lineIndex: Int, in plan: String) -> String {
        var lines = plan.components(separatedBy: "\n")
        guard lines.indices.contains(lineIndex),
              let parsed = parse(lines[lineIndex]) else {
            return plan
        }

        let marker = parsed.marker.isEmpty ? "- " : parsed.marker
        let checkbox = parsed.isCompleted ? "[ ]" : "[x]"
        lines[lineIndex] = "\(parsed.indent)\(marker)\(checkbox) \(parsed.text)"
        return lines.joined(separator: "\n")
    }

    private static func parse(
        _ line: String
    ) -> AgentDetailsParsedPlanLine? {
        let indent = String(line.prefix { $0 == " " || $0 == "\t" })
        let content = String(line.dropFirst(indent.count))
            .trimmingCharacters(in: .whitespacesAndNewlines)

        guard !content.isEmpty else { return nil }
        guard !content.hasPrefix("#"),
              !content.hasPrefix("```"),
              !content.allSatisfy({
                  $0 == "-" || $0 == "*" || $0 == "_"
              }) else {
            return nil
        }

        var remainder = content
        var marker = ""
        let bullets = ["- ", "* ", "+ ", "• "]

        if let bullet = bullets.first(where: { remainder.hasPrefix($0) }) {
            marker = bullet
            remainder = String(remainder.dropFirst(bullet.count))
        } else if let numbered = numberedMarker(in: remainder) {
            marker = numbered.marker
            remainder = numbered.remainder
        }

        var isCompleted = false

        if remainder.count >= 4 {
            let prefix = Array(remainder.prefix(4))
            if prefix[0] == "[",
               prefix[2] == "]",
               prefix[3] == " " || prefix[3] == "\t",
               prefix[1] == " " || prefix[1] == "x" || prefix[1] == "X" {
                isCompleted = prefix[1] != " "
                remainder = String(remainder.dropFirst(4))
            }
        }

        let text = remainder.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty else { return nil }

        return AgentDetailsParsedPlanLine(
            indent: indent,
            marker: marker,
            isCompleted: isCompleted,
            text: text
        )
    }

    private static func numberedMarker(
        in text: String
    ) -> (marker: String, remainder: String)? {
        let digits = text.prefix { $0.isNumber }
        guard !digits.isEmpty, digits.count <= 3 else { return nil }

        let afterDigits = text.dropFirst(digits.count)
        guard let separator = afterDigits.first,
              separator == "." || separator == ")" else {
            return nil
        }

        let afterSeparator = afterDigits.dropFirst()
        guard let whitespace = afterSeparator.first,
              whitespace == " " || whitespace == "\t" else {
            return nil
        }

        var markerEnd = afterSeparator.startIndex
        while markerEnd < text.endIndex,
              text[markerEnd] == " " || text[markerEnd] == "\t" {
            markerEnd = text.index(after: markerEnd)
        }

        return (
            marker: String(text[..<markerEnd]),
            remainder: String(text[markerEnd...])
        )
    }
}
