import Foundation

enum UnlockStatus: String, CaseIterable {
    case locked
    case requestSubmitted
    case userReportedUnlocked

    var title: String {
        switch self {
        case .locked:
            return "SIM locked"
        case .requestSubmitted:
            return "Unlock requested"
        case .userReportedUnlocked:
            return "Unlocked (user-reported)"
        }
    }

    var explanation: String {
        switch self {
        case .locked:
            return "Contact your carrier to ask whether your iPhone is eligible for a SIM unlock."
        case .requestSubmitted:
            return "Wait for your carrier to confirm that the unlock has been approved and completed."
        case .userReportedUnlocked:
            return "You marked this as unlocked after carrier confirmation. This app cannot verify your iPhone’s actual SIM-lock status."
        }
    }

    var nextActionTitle: String? {
        switch self {
        case .locked:
            return "I submitted a request to my carrier"
        case .requestSubmitted:
            return "My carrier confirmed the unlock"
        case .userReportedUnlocked:
            return nil
        }
    }

    var next: UnlockStatus? {
        switch self {
        case .locked:
            return .requestSubmitted
        case .requestSubmitted:
            return .userReportedUnlocked
        case .userReportedUnlocked:
            return nil
        }
    }
}
