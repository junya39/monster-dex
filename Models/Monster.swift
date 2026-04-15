import Foundation

enum MonsterCollectionStatus: String, Codable, Hashable {
    case locked
    case unlocked
    case evolved

    var isUnlocked: Bool {
        switch self {
        case .locked:
            return false
        case .unlocked, .evolved:
            return true
        }
    }

    var displayText: String {
        switch self {
        case .locked:
            return "未解放"
        case .unlocked:
            return "解放済み"
        case .evolved:
            return "進化済み"
        }
    }
}

struct Monster: Identifiable, Codable, Hashable {
    let id: String
    let dexNumber: Int
    let name: String
    let nickname: String
    let imageName: String
    let type: MonsterType
    let evolutionStage: Int
    let description: String
    let unlockCondition: String
    let nextEvolutionId: String?
    var isUnlocked: Bool
    var collectionStatus: MonsterCollectionStatus
    var currentLevel: Int?
    var currentXP: Int?
    var discoveredAt: Date?
    var lastUsedAt: Date?
    var favorite: Bool

    init(
        id: String,
        dexNumber: Int,
        name: String,
        nickname: String,
        imageName: String,
        type: MonsterType,
        evolutionStage: Int,
        description: String,
        unlockCondition: String,
        nextEvolutionId: String?,
        isUnlocked: Bool,
        collectionStatus: MonsterCollectionStatus? = nil,
        currentLevel: Int? = nil,
        currentXP: Int? = nil,
        discoveredAt: Date? = nil,
        lastUsedAt: Date? = nil,
        favorite: Bool = false
    ) {
        self.id = id
        self.dexNumber = dexNumber
        self.name = name
        self.nickname = nickname
        self.imageName = imageName
        self.type = type
        self.evolutionStage = evolutionStage
        self.description = description
        self.unlockCondition = unlockCondition
        self.nextEvolutionId = nextEvolutionId
        self.isUnlocked = isUnlocked
        self.collectionStatus = collectionStatus ?? (isUnlocked ? .unlocked : .locked)
        self.currentLevel = currentLevel
        self.currentXP = currentXP
        self.discoveredAt = discoveredAt
        self.lastUsedAt = lastUsedAt
        self.favorite = favorite
    }
}

extension Monster {
    var isDisclosed: Bool {
        collectionStatus.isUnlocked
    }

    var displayName: String {
        isDisclosed ? name : "？？？？"
    }

    var displayNickname: String {
        isDisclosed ? nickname : "未解放のモンスター"
    }

    var displayDescription: String {
        isDisclosed ? description : "このモンスターはまだ図鑑に登録されていません。"
    }

    var statusText: String {
        collectionStatus.displayText
    }

    var dexNumberText: String {
        String(format: "%03d", dexNumber)
    }

    var nextEvolutionText: String {
        nextEvolutionId ?? "なし"
    }

    var displayStageText: String {
        isDisclosed ? "Stage \(evolutionStage)" : "--"
    }

    var displayNextEvolutionText: String {
        isDisclosed ? "次の進化: \(nextEvolutionText)" : "次の進化: ？？？？"
    }
}
