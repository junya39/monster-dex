# Monster Dex Sandbox

KintoreSwift に後から移植しやすいように、モンスター図鑑の土台だけを分離した SwiftUI 実装です。

`MonsterDexSampleApp.xcodeproj` を Xcode で開けば、そのままサンプルアプリとして動かせます。

## Files

- `Models/MonsterType.swift`: タイプ定義と表示用メタデータ
- `Models/Monster.swift`: 図鑑モデルと将来拡張用の状態プロパティ
- `Data/MonsterDexData.swift`: 15体の初期データ
- `ViewModels/MonsterDexStore.swift`: 一覧/達成率/状態更新を持つ軽量ストア
- `Views/MonsterDexListView.swift`: 2列グリッドの図鑑一覧
- `Views/MonsterDetailView.swift`: 図鑑詳細画面
- `Views/MonsterDexRootView.swift`: プレビューや仮エントリ用ルート
- `MonsterDexSampleApp/MonsterDexSampleApp.swift`: Xcode サンプルアプリのエントリ
- `MonsterDexSampleApp.xcodeproj`: standalone で開ける Xcode プロジェクト

## Notes

- 画像名は `monster_001` ... `monster_015` を前提にしています。
- `MonsterCollectionStatus` を追加しているので、将来の `未解放 / 解放済み / 進化済み` にそのまま広げられます。
- SQLite 連携時は `MonsterDexStore` を repository / manager に差し替える想定です。
