import SwiftUI

struct MonsterDexRootView: View {
    @StateObject private var store = MonsterDexStore()

    var body: some View {
        NavigationStack {
            MonsterDexListView(store: store)
        }
    }
}

enum MonsterDexTheme {
    static let background = Color(red: 0.06, green: 0.07, blue: 0.09)
    static let card = Color(red: 0.12, green: 0.13, blue: 0.16)
    static let cardAccent = Color(red: 0.17, green: 0.20, blue: 0.24)
    static let glow = Color(red: 0.33, green: 0.82, blue: 0.62)
}

#Preview {
    MonsterDexRootView()
}
