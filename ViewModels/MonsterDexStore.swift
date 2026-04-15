import Foundation

@MainActor
final class MonsterDexStore: ObservableObject {
    @Published private(set) var monsters: [Monster]

    init(monsters: [Monster] = MonsterDexData.sampleMonsters) {
        self.monsters = monsters.sorted { $0.dexNumber < $1.dexNumber }
    }

    var unlockedCount: Int {
        monsters.filter { $0.collectionStatus.isUnlocked }.count
    }

    var totalCount: Int {
        monsters.count
    }

    var completionRate: Int {
        guard totalCount > 0 else { return 0 }
        return Int((Double(unlockedCount) / Double(totalCount) * 100).rounded())
    }

    func monster(id: String) -> Monster? {
        monsters.first { $0.id == id }
    }

    func updateStatus(for id: String, status: MonsterCollectionStatus) {
        guard let index = monsters.firstIndex(where: { $0.id == id }) else { return }
        monsters[index].collectionStatus = status
        monsters[index].isUnlocked = status.isUnlocked
    }

    func replace(with monsters: [Monster]) {
        self.monsters = monsters.sorted { $0.dexNumber < $1.dexNumber }
    }
}
