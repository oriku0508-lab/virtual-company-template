# Virtual Company Template

**Claude Code 上で動かす、個人用の仮想組織テンプレート。**

「秘書」「CEO」「開発」「PM」「デザイナー」「マーケ」「法務」「経理」「営業」など、会社の各部署を表すフォルダ構成と、それぞれの役割を定義した CLAUDE.md（指示書）から成ります。

これを `~/.company/` 等に置いておけば、Claude Code を起動した瞬間に **「あなた専属の秘書 + 各部署スタッフ」** として振る舞ってくれます。

---

## できること

- 🗂 **TODO 管理**：秘書が朝晩のタスク確認をサポート
- 💬 **壁打ち・相談**：何でも秘書に話しかけられる
- 📝 **メモ・ナレッジの構造化**：1 トピック 1 ファイルで自動整理
- 🧭 **意思決定ログ**：CEO が判断を `ceo/decisions/` に蓄積
- 📅 **週次レビュー**：`reviews/` に自動生成
- 🎯 **プロジェクト管理**：PM 部門が複数案件を俯瞰
- 🔒 **法務雛形**：プライバシーポリシー、利用規約、特商法表記の下敷き
- ✏️ **マーケ素材**：コンテンツ企画とキャンペーンを別フォルダで管理

不要な部署はフォルダごと消して構いません。

---

## 前提

- macOS / Linux（bash が動く環境）
- [Claude Code](https://www.anthropic.com/claude-code) がインストール済み
- ターミナルに慣れていなくても、コピペで進められます

---

## セットアップ（3 分）

### 1. このリポジトリをダウンロード

```bash
git clone https://github.com/oriku0508-lab/virtual-company-template.git
cd virtual-company-template
```

ダウンロードだけなら ZIP DL でも OK：右上の **Code** → **Download ZIP**。

### 2. セットアップスクリプトを実行

```bash
bash setup.sh
```

対話形式で以下を聞かれます：

- 会社名 / 屋号
- あなたの名前
- 事業・活動
- ミッション
- 言語（デフォルト: 日本語）
- 配置先パス（デフォルト: `~/.company/`）

入力した内容で `CLAUDE.md` の placeholder が埋められ、指定パスに配置されます。

### 3. Claude Code で起動

```bash
cd ~/.company       # （配置先パスが ~/.company/ の場合）
claude
```

最初の話しかけ：

> 秘書、こんにちは。今やるべきことを教えて

秘書がオーナープロフィールを参照しつつ、現在の TODO や状況を整理してくれます。

---

## 構成

```
.
├── CLAUDE.md                # ルート定義（オーナープロフィール + 全体ルール）
├── secretary/               # 秘書室（窓口）
│   ├── inbox/               # 未整理のクイックキャプチャ
│   ├── todos/               # 日次タスク管理
│   └── notes/               # 壁打ち・メモ
├── ceo/                     # CEO（意思決定）
│   └── decisions/
├── reviews/                 # 週次・月次レビュー
├── strategy/                # 経営戦略
├── engineering/             # 開発部
│   ├── docs/
│   └── debug-log/
├── pm/                      # PM 部門
│   ├── projects/
│   └── tickets/
├── designer/                # デザイナー
│   ├── guidelines/
│   └── reviews/
├── marketing/               # マーケティング
│   ├── content-plan/
│   └── campaigns/
├── legal/                   # 法務
│   ├── contracts/
│   ├── compliance/
│   ├── privacy/
│   └── templates/
├── finance/                 # 経理
│   ├── invoices/
│   └── expenses/
├── sales/                   # 営業
│   ├── clients/
│   └── proposals/
└── creative/                # クリエイティブ
    ├── briefs/
    └── assets/
```

各フォルダには `CLAUDE.md`（その部署のルール）と `_template.md`（新規ファイル作成時に複製する雛形）が入っています。

---

## 使い方のヒント

### 秘書を窓口にする

何でも `秘書、〜` と話しかけるところから始めると流れが安定します。

```
秘書、最近忙しくて何やってたか分からない。整理して。
秘書、明日締切のものをリストアップして。
秘書、〇〇部に振り分けてほしい案件があるんだけど…
```

### パーソナライズメモを育てる

`CLAUDE.md` の最後の **「パーソナライズメモ」** に：

- 自分のクセ（焦りやすい / 集中できる時間帯）
- プロジェクトの背景
- 「絶対やってほしくないこと」

を書き足していくと、Claude の応対が日に日に賢くなります。

### 部署を増減する

不要な部署はフォルダごと削除して OK（後で `mkdir` で復活も可能）。

新しい部署を作りたい場合：

1. フォルダ作成 `mkdir mydept`
2. `mydept/CLAUDE.md` を作って役割を書く
3. 他の部署と同様に `_template.md` を作る

ルート `CLAUDE.md` の組織図にも追記すると Claude が認識しやすくなります。

---

## ライセンス

MIT。改変・再配布自由です。

## 元ネタ

個人開発者・小規模チーム向けに「Claude Code を秘書 + 各部署スタッフとして動かす」運用を共有するためのテンプレートです。
