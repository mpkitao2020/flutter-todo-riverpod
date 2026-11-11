# Codex の使い方（このリポジトリ）

2026-11-11 時点の OpenAI Codex 公式ドキュメントに合わせてある。推測でパスを増やしていない。

## 何をリポジトリに置いたか

| 種類 | パス | 公式の位置づけ |
| --- | --- | --- |
| 常時読む指示 | `AGENTS.md` | リポジトリのルート。ビルド、規約、禁止事項 |
| スキル | `.agents/skills/<名前>/SKILL.md` | リポジトリ共有のスキル。必要なときだけ本文を読む |
| プロジェクト設定 | `.codex/config.toml` | プロジェクトを信頼したときだけ有効 |

個人の設定は `~/.codex/config.toml`、個人のスキルは `~/.agents/skills` に置く。それらはコミットしない。

## 公式ドキュメントで確認したこと

- [AGENTS.md](https://learn.chatgpt.com/docs/agent-configuration/agents-md) は、グローバルでは `~/.codex/AGENTS.md`、プロジェクトではルートから作業ディレクトリへ降りながら `AGENTS.override.md` の次に `AGENTS.md` を読む。ディレクトリごとに 1 ファイルまで。短く保つ。
- [Customization](https://learn.chatgpt.com/docs/customization/overview) は、AGENTS.md を毎回の規約、スキルを繰り返し作業の手順と分けている。スキルはメタデータだけを先に見せ、選ばれたときだけ `SKILL.md` を読む。
- [Build skills](https://learn.chatgpt.com/docs/build-skills.md) は、スキルをディレクトリとし、`SKILL.md` に `name` と `description` を必須としている。リポジトリでは `.agents/skills` を、カレントからルートまで探す。同じ `name` はマージしない。
- [Config basics](https://learn.chatgpt.com/docs/config-file/config-basic.md) は、ユーザー設定が `~/.codex/config.toml`、プロジェクト上書きが `.codex/config.toml` だと説明している。プロジェクト側は信頼済みのときだけ読まれる。優先順位は CLI、プロジェクト、プロファイル、ユーザー設定の順。
- [Codex Manual](https://learn.chatgpt.com/docs/codex-manual) は、AGENTS.md にレイアウト、実行方法、テスト、規約、禁止、完了条件を書くことを勧めている。

## このリポジトリで選んだこと

- `AGENTS.md` はコマンド、構成、テスト、ブランチ、禁止だけにした。手順の詳細はスキルへ分け、毎回の文脈を膨らませない。
- スキルは 4 つ: 機能追加、テスト追加、確認コマンド、環境の変更。`description` に日本語と英語のきっかけを書き、どちらの依頼でも選ばれやすくした。
- `.codex/config.toml` は `sandbox_mode = "workspace-write"` と `approval_policy = "on-request"` だけにした。モデル名は書かない。個人や組織の設定を上書きしないため。`approval_policy = "never"` や `sandbox_mode = "danger-full-access"` はリポジトリに置かない。
- `shell_environment_policy.ignore_default_excludes = false` により、名前に KEY、SECRET、TOKEN を含む環境変数をコマンドへ渡さない。Firebase の秘密鍵を Codex のコマンドラインに載せない、という方針と揃える。
- プロジェクトを信頼するまでは `.codex/` は無視される。クローンした直後に Codex へ信頼を付ける。

## 作業の始め方

1. リポジトリを信頼する。
2. 依頼は具体的にする。例: 「期限の表示を足して。`add-feature` と `add-tests` に従い、`develop` 向けのブランチで」。
3. 完了前に `run-checks` のコマンドを実行させる。
4. 生成コードと日本語の PR 説明までを同じブランチに含める。

スキル本文を直したら Codex は変更を検知する。一覧に出ないときは Codex を再起動する。
