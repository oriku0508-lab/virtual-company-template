#!/usr/bin/env bash
# Virtual Company セットアップスクリプト
# 対話形式で CLAUDE.md の placeholder を埋め、指定パスに配置する。

set -euo pipefail

# ─── helpers ────────────────────────────────────────────────
say()   { printf "\033[36m%s\033[0m\n" "$*"; }
warn()  { printf "\033[33m%s\033[0m\n" "$*"; }
ok()    { printf "\033[32m%s\033[0m\n" "$*"; }
fail()  { printf "\033[31m%s\033[0m\n" "$*"; exit 1; }

ask() {
  local prompt="$1"
  local default="${2:-}"
  local input
  if [[ -n "$default" ]]; then
    read -r -p "$prompt [$default]: " input
    echo "${input:-$default}"
  else
    read -r -p "$prompt: " input
    echo "$input"
  fi
}

# ─── intro ──────────────────────────────────────────────────
clear
say "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
say "  Virtual Company セットアップ"
say "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo
echo "Claude Code 上で動かす個人用の仮想組織テンプレを"
echo "あなたの情報に合わせて設定し、お好きな場所に配置します。"
echo

# ─── prompts ────────────────────────────────────────────────
COMPANY_NAME=$(ask "会社名 / 屋号（例: My Company）" "My Company")
OWNER_NAME=$(ask "あなたの名前")
BUSINESS=$(ask "事業・活動（例: iOSアプリ開発 / フリーランスデザイナー）")
MISSION=$(ask "ミッション・目標（例: 個人開発でアプリを App Store に出す）")
LANGUAGE=$(ask "メイン言語" "日本語")
TODAY=$(date +%Y-%m-%d)

DEFAULT_DEST="$HOME/.company"
DEST=$(ask "配置先のパス" "$DEFAULT_DEST")

# ─── confirm ────────────────────────────────────────────────
echo
say "確認:"
echo "  会社名:   $COMPANY_NAME"
echo "  オーナー: $OWNER_NAME"
echo "  事業:     $BUSINESS"
echo "  ミッション: $MISSION"
echo "  言語:     $LANGUAGE"
echo "  作成日:   $TODAY"
echo "  配置先:   $DEST"
echo

read -r -p "この内容で進めますか？ [y/N]: " yn
case "$yn" in
  y|Y|yes|YES) ;;
  *) fail "中止しました。" ;;
esac

# ─── conflict check ────────────────────────────────────────
if [[ -e "$DEST" ]]; then
  warn "$DEST はすでに存在します。"
  read -r -p "上書きしますか？（既存ファイルは消えます） [y/N]: " yn
  case "$yn" in
    y|Y|yes|YES) rm -rf "$DEST" ;;
    *) fail "中止しました。別のパスを指定してください。" ;;
  esac
fi

# ─── copy ──────────────────────────────────────────────────
SRC="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$DEST"

# テンプレ本体をコピー（setup.sh と .git は除外）
rsync -a \
  --exclude='setup.sh' \
  --exclude='README.md' \
  --exclude='.git' \
  --exclude='LICENSE' \
  "$SRC/" "$DEST/"

# ─── substitute placeholders ───────────────────────────────
ROOT_CLAUDE="$DEST/CLAUDE.md"

# sed で安全に置換するためのエスケープ
escape() {
  printf '%s' "$1" | sed -e 's/[\/&|]/\\&/g'
}

E_COMPANY=$(escape "$COMPANY_NAME")
E_OWNER=$(escape "$OWNER_NAME")
E_BUSINESS=$(escape "$BUSINESS")
E_MISSION=$(escape "$MISSION")
E_LANGUAGE=$(escape "$LANGUAGE")
E_DATE=$(escape "$TODAY")

# macOS / Linux 両対応の sed -i
if sed --version >/dev/null 2>&1; then
  SED_INPLACE=(-i)
else
  SED_INPLACE=(-i '')
fi

sed "${SED_INPLACE[@]}" \
  -e "s|{{COMPANY_NAME}}|$E_COMPANY|g" \
  -e "s|{{OWNER_NAME}}|$E_OWNER|g" \
  -e "s|{{BUSINESS_DESCRIPTION}}|$E_BUSINESS|g" \
  -e "s|{{MISSION}}|$E_MISSION|g" \
  -e "s|{{PRIMARY_LANGUAGE}}|$E_LANGUAGE|g" \
  -e "s|{{CREATED_DATE}}|$E_DATE|g" \
  "$ROOT_CLAUDE"

# ─── done ──────────────────────────────────────────────────
ok ""
ok "✓ セットアップ完了！"
ok ""
echo "次のステップ:"
echo "  1. cd $DEST"
echo "  2. claude  （Claude Code を起動）"
echo "  3. 「秘書、こんにちは」と話しかける"
echo
echo "編集したくなったら $ROOT_CLAUDE を直接書き換えてください。"
echo "「パーソナライズメモ」の節は徐々に書き足すと、Claude の対応が賢くなります。"
echo
