---
name: add-feature
description: >
  この Flutter TODO に画面、リポジトリ、プロバイダ、ドメインモデルを足すときに使う。
  feature ブランチ、feature-first、Riverpod、freezed、日本語コメントが対象。
  Use when adding a feature, screen, repository, provider, or model to flutter_todo.
---

# 機能を足す

1. `develop` を最新にして `feature/<名前>` を切る。`develop` や `main` に直接コミットしない。
2. 置き場所は `lib/features/<機能>/`。
   - `domain`: freezed のモデルと repository のインターフェース。Flutter や Firebase に依存しない。
   - `data`: Firestore や Auth の実装。
   - `application`: `@riverpod` のプロバイダ。テストで override するなら `dependencies` を書く。
   - `presentation`: Widget。SDK を直接呼ばず、プロバイダだけを watch する。
3. エントリポイントは `lib/main.dart` のまま。環境ごとの main は作らない。
4. コメントは日本語。利用者が見る文言も日本語。
5. 同じブランチに unit か widget のテストを足す。手順は `add-tests` スキル。
6. `fvm dart run build_runner build` のあと、生成ファイルをコミットする。
7. `./scripts/check.sh`（Windows は `.\scripts\check.ps1`）が通ってから PR を `develop` 向けに開く。説明は日本語。

既存の `AppEnv` と flavor 名（`local` `develop` `staging` `production`）を変えない。
