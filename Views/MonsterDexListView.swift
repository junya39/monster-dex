import SwiftUI
import UIKit

struct MonsterDexListView: View {
    @ObservedObject var store: MonsterDexStore

    private let columns = [
        GridItem(.flexible(), spacing: 14, alignment: .top),
        GridItem(.flexible(), spacing: 14, alignment: .top)
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                summaryCard
                sectionTitle

                LazyVGrid(columns: columns, alignment: .center, spacing: 18) {
                    ForEach(store.monsters) { monster in
                        NavigationLink {
                            MonsterDetailView(monster: monster)
                        } label: {
                            MonsterDexCard(monster: monster)
                        }
                        .buttonStyle(.plain)
                        .frame(maxWidth: .infinity, alignment: .top)
                    }
                }
            }
            .padding(.horizontal, 18)
            .padding(.vertical, 16)
        }
        .background(MonsterDexTheme.background.ignoresSafeArea())
    }

    private var summaryCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 12) {
                summaryMetric(title: "解放数", value: "\(store.unlockedCount) / \(store.totalCount)")
                summaryMetric(title: "達成率", value: "\(store.completionRate)%")
            }

            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text("収集進捗")
                        .font(.caption.weight(.semibold))
                        .foregroundColor(.white.opacity(0.68))
                    Spacer()
                    Text("\(store.completionRate)%")
                        .font(.caption.weight(.bold))
                        .foregroundColor(.white.opacity(0.9))
                }

                GeometryReader { proxy in
                    ZStack(alignment: .leading) {
                        RoundedRectangle(cornerRadius: 999, style: .continuous)
                            .fill(Color.white.opacity(0.08))

                        RoundedRectangle(cornerRadius: 999, style: .continuous)
                            .fill(
                                LinearGradient(
                                    colors: [Color.green.opacity(0.95), MonsterDexTheme.glow],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .frame(width: max(proxy.size.width * CGFloat(store.completionRate) / 100, 10))
                    }
                }
                .frame(height: 10)
            }
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [MonsterDexTheme.card, MonsterDexTheme.cardAccent],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
        )
        .overlay(
            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .stroke(Color.white.opacity(0.08), lineWidth: 1)
        )
    }

    private var sectionTitle: some View {
        Text("モンスター図鑑")
            .font(.title3.weight(.bold))
            .foregroundColor(.white)
            .padding(.top, 2)
    }

    private func summaryMetric(title: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.caption.weight(.medium))
                .foregroundColor(.white.opacity(0.7))
            Text(value)
                .font(.title3.weight(.bold))
                .foregroundColor(.white)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.black.opacity(0.22))
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}

private struct MonsterDexCard: View {
    let monster: Monster

    private let cardHeight: CGFloat = 326
    private let headerHeight: CGFloat = 42
    private let artworkHeight: CGFloat = 120
    private let infoHeight: CGFloat = 58
    private let metadataRowMinHeight: CGFloat = 36

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            headerBand
                .frame(height: headerHeight)

            ZStack {
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .fill(Color.black.opacity(0.22))

                MonsterArtworkView(imageName: monster.imageName, isUnlocked: monster.collectionStatus.isUnlocked)
                    .frame(maxWidth: .infinity)
                    .frame(height: artworkHeight)
            }
            .frame(height: artworkHeight)
            .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))

            VStack(alignment: .leading, spacing: 6) {
                Text(monster.displayName)
                    .font(.headline.weight(.bold))
                    .foregroundColor(.white)
                    .lineLimit(1)

                Text(monster.displayNickname)
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.7))
                    .lineLimit(2)
                    .frame(minHeight: 32, alignment: .topLeading)
            }
            .frame(minHeight: infoHeight, alignment: .topLeading)
            .frame(maxWidth: .infinity, alignment: .leading)

            Spacer(minLength: 0)

            HStack(alignment: .center, spacing: 8) {
                bottomLeadingView
                    .frame(maxWidth: .infinity, alignment: .leading)
                Spacer(minLength: 6)
                stageBadge
            }
            .frame(minHeight: metadataRowMinHeight, alignment: .bottom)
            .padding(.top, 6)
            .padding(.bottom, 2)
        }
        .padding(13)
        .frame(maxWidth: .infinity, minHeight: cardHeight, maxHeight: cardHeight, alignment: .top)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(MonsterDexTheme.card)
        )
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .padding(1)
        .shadow(color: Color.black.opacity(0.12), radius: 6, x: 0, y: 3)
        .overlay(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(
                    LinearGradient(
                        colors: [Color.white.opacity(0.12), Color.white.opacity(0.025)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: 1
                )
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .stroke(Color.white.opacity(0.02), lineWidth: 1)
                .padding(4)
        )
    }

    private var headerBand: some View {
        HStack(spacing: 10) {
            HStack(spacing: 6) {
                Image(systemName: "book.closed.fill")
                    .font(.caption2.weight(.bold))
                Text("#\(monster.dexNumberText)")
                    .font(.caption.weight(.bold))
            }
            .foregroundColor(.white.opacity(0.82))
            .lineLimit(1)
            .layoutPriority(2)

            Spacer(minLength: 8)

            statusBadge
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 9)
        .padding(.vertical, 8)
        .background(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .fill(Color.black.opacity(0.22))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .stroke(Color.white.opacity(0.06), lineWidth: 1)
        )
    }

    private var statusBadge: some View {
        Text(monster.statusText)
            .font(.caption2.weight(.bold))
            .foregroundColor(monster.collectionStatus.isUnlocked ? .green : .white.opacity(0.7))
            .lineLimit(1)
            .minimumScaleFactor(0.8)
            .padding(.horizontal, 8)
            .padding(.vertical, 6)
            .background(monster.collectionStatus.isUnlocked ? Color.green.opacity(0.16) : Color.white.opacity(0.08))
            .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
            .layoutPriority(2)
    }

    private var typeBadge: some View {
        HStack(spacing: 6) {
            Image(systemName: monster.type.iconName)
            Text(monster.type.displayName)
        }
        .font(.caption.weight(.semibold))
        .foregroundColor(monster.type.tintColor)
        .lineLimit(1)
        .minimumScaleFactor(0.8)
        .padding(.horizontal, 8)
        .padding(.vertical, 6)
        .background(monster.type.tintColor.opacity(0.14))
        .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
    }

    private var stageBadge: some View {
        HStack(spacing: 5) {
            Image(systemName: "arrow.triangle.branch")
            Text(monster.displayStageText)
        }
        .font(.caption.weight(.semibold))
        .foregroundColor(.white.opacity(monster.isDisclosed ? 0.8 : 0.52))
        .lineLimit(1)
        .minimumScaleFactor(0.8)
        .padding(.horizontal, 8)
        .padding(.vertical, 6)
        .background(Color.white.opacity(monster.isDisclosed ? 0.08 : 0.05))
        .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
        .layoutPriority(2)
    }

    @ViewBuilder
    private var bottomLeadingView: some View {
        if monster.isDisclosed {
            typeBadge
        } else {
            HStack(spacing: 5) {
                Image(systemName: "questionmark.circle.fill")
                Text("Unknown")
            }
            .font(.caption.weight(.semibold))
            .foregroundColor(.white.opacity(0.6))
            .lineLimit(1)
            .minimumScaleFactor(0.8)
            .padding(.horizontal, 8)
            .padding(.vertical, 6)
            .background(Color.white.opacity(0.05))
            .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
        }
    }
}

struct MonsterArtworkView: View {
    let imageName: String
    let isUnlocked: Bool

    private var artworkImage: Image {
        if let uiImage = UIImage(named: imageName) {
            return Image(uiImage: uiImage)
        }
        return Image(systemName: "photo.artframe")
    }

    var body: some View {
        ZStack {
            artworkImage
                .resizable()
                .scaledToFit()
                .padding(.horizontal, 10)
                .padding(.vertical, 8)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .opacity(isUnlocked ? 1 : 0.18)
                .overlay {
                    if !isUnlocked {
                        artworkImage
                            .resizable()
                            .scaledToFit()
                            .padding(.horizontal, 10)
                            .padding(.vertical, 8)
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .colorMultiply(.black)
                            .saturation(0)
                    }
                }

            if !isUnlocked {
                Image(systemName: "lock.fill")
                    .font(.title3.weight(.bold))
                    .foregroundColor(.white.opacity(0.86))
                    .padding(10)
                    .background(Color.black.opacity(0.72))
                    .clipShape(Circle())
            }
        }
    }
}

#Preview {
    NavigationStack {
        MonsterDexListView(store: MonsterDexStore())
    }
}
