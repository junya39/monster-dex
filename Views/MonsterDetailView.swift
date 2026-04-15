import SwiftUI

struct MonsterDetailView: View {
    let monster: Monster

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                artworkHeader
                infoCard
            }
            .padding()
        }
        .background(MonsterDexTheme.background.ignoresSafeArea())
        .navigationTitle(monster.displayName)
        .navigationBarTitleDisplayMode(.inline)
    }

    private var artworkHeader: some View {
        ZStack(alignment: .topLeading) {
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [monster.type.tintColor.opacity(0.28), MonsterDexTheme.card],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )

            VStack(spacing: 16) {
                HStack {
                    Text("#\(monster.dexNumberText)")
                        .font(.headline.weight(.bold))
                        .foregroundColor(.white.opacity(0.8))
                    Spacer()
                    statusBadge
                }

                MonsterArtworkView(imageName: monster.imageName, isUnlocked: monster.collectionStatus.isUnlocked)
                    .frame(maxWidth: .infinity)
                    .frame(height: 250)
            }
            .padding(20)
        }
        .frame(height: 340)
        .overlay(
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .stroke(Color.white.opacity(0.08), lineWidth: 1)
        )
    }

    private var infoCard: some View {
        VStack(alignment: .leading, spacing: 22) {
            VStack(alignment: .leading, spacing: 6) {
                Text(monster.displayName)
                    .font(.title2.weight(.bold))
                    .foregroundColor(.white)
                Text(monster.displayNickname)
                    .font(.subheadline.weight(.medium))
                    .foregroundColor(.white.opacity(0.72))
            }

            HStack(spacing: 10) {
                detailBadge(
                    title: "Type",
                    value: monster.type.displayName,
                    systemImage: monster.type.iconName,
                    tint: monster.type.tintColor
                )
                detailBadge(
                    title: "Stage",
                    value: "Stage \(monster.evolutionStage)",
                    systemImage: "arrow.triangle.branch",
                    tint: .green
                )
            }

            detailSection(title: "説明", value: monster.displayDescription)
            detailSection(title: "進化先ID", value: monster.displayNextEvolutionText)
            detailSection(title: "解放条件", value: monster.unlockCondition)
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 22)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(MonsterDexTheme.card)
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .stroke(Color.white.opacity(0.08), lineWidth: 1)
        )
    }

    private func detailBadge(title: String, value: String, systemImage: String, tint: Color) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack(spacing: 5) {
                Image(systemName: systemImage)
                    .font(.caption.weight(.bold))
                Text(title)
                    .font(.caption)
            }
            .foregroundColor(.white.opacity(0.6))

            Text(value)
                .font(.headline.weight(.bold))
                .foregroundColor(.white)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(tint.opacity(0.16))
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .stroke(tint.opacity(0.18), lineWidth: 1)
        )
    }

    private func detailSection(title: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title)
                .font(.caption.weight(.semibold))
                .foregroundColor(.white.opacity(0.6))
            Text(value)
                .font(.body)
                .foregroundColor(.white)
                .lineSpacing(2)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var statusBadge: some View {
        Text(monster.statusText)
            .font(.caption2.weight(.bold))
            .foregroundColor(monster.collectionStatus.isUnlocked ? .green : .white.opacity(0.7))
            .lineLimit(1)
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(monster.collectionStatus.isUnlocked ? Color.green.opacity(0.16) : Color.white.opacity(0.08))
            .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
    }
}

#Preview {
    NavigationStack {
        MonsterDetailView(monster: MonsterDexData.sampleMonsters[0])
    }
}
