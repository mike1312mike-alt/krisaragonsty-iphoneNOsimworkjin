import SwiftUI

struct ContentView: View {
    @AppStorage("unlockStatus") private var storedStatus = UnlockStatus.locked.rawValue
    @State private var isShowingResetConfirmation = false
    @State private var isShowingUnlockConfirmation = false

    private var status: UnlockStatus? {
        UnlockStatus(rawValue: storedStatus)
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                Group {
                    if let status {
                        statusContent(for: status)
                    } else {
                        invalidStatusContent
                    }
                }
                .padding()
            }
            .navigationTitle("SIM Unlock Guide")
        }
    }

    private func statusContent(for status: UnlockStatus) -> some View {
        VStack(alignment: .leading, spacing: 20) {
            Label(status.title, systemImage: statusIcon(for: status))
                .font(.title2.weight(.semibold))
                .accessibilityAddTraits(.isHeader)

            Text(status.explanation)
                .foregroundStyle(.secondary)

            VStack(alignment: .leading, spacing: 12) {
                Text("What to do")
                    .font(.headline)

                Text("1. Contact the carrier that locked the iPhone and request an authorized unlock.")
                Text("2. Follow the carrier’s instructions and wait for confirmation.")
                Text("3. Return here only after your carrier confirms the unlock.")
            }
            .font(.body)

            if let actionTitle = status.nextActionTitle {
                Button(actionTitle) {
                    if status == .requestSubmitted {
                        isShowingUnlockConfirmation = true
                    } else {
                        advance(from: status)
                    }
                }
                .buttonStyle(.borderedProminent)
                .confirmationDialog(
                    "Confirm carrier authorization?",
                    isPresented: $isShowingUnlockConfirmation,
                    titleVisibility: .visible
                ) {
                    Button("Confirm user-reported unlock") {
                        advance(from: status)
                    }
                } message: {
                    Text("Only confirm this if your carrier authorized and completed the unlock.")
                }
            } else {
                Button("Start over") {
                    isShowingResetConfirmation = true
                }
                .buttonStyle(.bordered)
            }

            Text("This app provides guidance only. It cannot remove or verify an iPhone carrier lock.")
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .confirmationDialog(
            "Reset your app status?",
            isPresented: $isShowingResetConfirmation,
            titleVisibility: .visible
        ) {
            Button("Reset status", role: .destructive) {
                storedStatus = UnlockStatus.locked.rawValue
            }
        } message: {
            Text("Your carrier lock status will not change.")
        }
    }

    private var invalidStatusContent: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Saved status unavailable")
                .font(.title2.weight(.semibold))
            Text("The saved app status couldn’t be read. Reset it to continue. This will not change your iPhone’s carrier lock.")
                .foregroundStyle(.secondary)
            Button("Reset app status", role: .destructive) {
                storedStatus = UnlockStatus.locked.rawValue
            }
            .buttonStyle(.bordered)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func advance(from status: UnlockStatus) {
        guard let next = status.next else { return }
        storedStatus = next.rawValue
    }

    private func statusIcon(for status: UnlockStatus) -> String {
        switch status {
        case .locked:
            return "lock.fill"
        case .requestSubmitted:
            return "hourglass"
        case .userReportedUnlocked:
            return "checkmark.circle.fill"
        }
    }
}
