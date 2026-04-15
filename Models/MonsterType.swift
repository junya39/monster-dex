import SwiftUI

enum MonsterType: String, Codable, CaseIterable, Identifiable {
    case power
    case chaos
    case beast
    case speed
    case tank
    case cute
    case freak

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .power:
            return "Power"
        case .chaos:
            return "Chaos"
        case .beast:
            return "Beast"
        case .speed:
            return "Speed"
        case .tank:
            return "Tank"
        case .cute:
            return "Cute"
        case .freak:
            return "Freak"
        }
    }

    var tintColor: Color {
        switch self {
        case .power:
            return Color(red: 0.94, green: 0.36, blue: 0.28)
        case .chaos:
            return Color(red: 0.86, green: 0.29, blue: 0.47)
        case .beast:
            return Color(red: 0.73, green: 0.47, blue: 0.20)
        case .speed:
            return Color(red: 0.20, green: 0.75, blue: 0.84)
        case .tank:
            return Color(red: 0.41, green: 0.66, blue: 0.43)
        case .cute:
            return Color(red: 0.96, green: 0.66, blue: 0.74)
        case .freak:
            return Color(red: 0.58, green: 0.46, blue: 0.89)
        }
    }

    var iconName: String {
        switch self {
        case .power:
            return "bolt.fill"
        case .chaos:
            return "flame.fill"
        case .beast:
            return "pawprint.fill"
        case .speed:
            return "hare.fill"
        case .tank:
            return "shield.fill"
        case .cute:
            return "heart.fill"
        case .freak:
            return "eye.fill"
        }
    }
}
