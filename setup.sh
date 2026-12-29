#!/bin/bash
# このリポジトリの skill を、Claude Code と Codex から使えるようにリンクする。
# 何度実行しても同じ結果になる。既存のファイルは消さず、バックアップに移す。
set -euo pipefail

REPO="$(cd "$(dirname "$0")" && pwd -P)"

link_skills() { # $1: skill の置き場所
    local dest="$1" src name target backup

    mkdir -p "$dest"
    for src in "$REPO"/*/SKILL.md; do
        src="$(dirname "$src")"
        name="$(basename "$src")"
        target="$dest/$name"
        if [[ -L "$target" && "$(readlink "$target")" == "$src" ]]; then
            echo "変更なし: $target"
            continue
        fi
        if [[ -e "$target" || -L "$target" ]]; then
            # skill として読まれないように、置き場所の外へ移す
            backup="$dest-backup/$name.$(date +%Y%m%d%H%M%S).$$"
            mkdir -p "$dest-backup"
            mv "$target" "$backup"
            echo "退避: $target -> $backup"
        fi
        ln -s "$src" "$target"
        echo "リンク: $target -> $src"
    done

    # リポジトリからなくなった skill のリンクを外す
    for target in "$dest"/*; do
        if [[ -L "$target" && ! -e "$target" && "$(readlink "$target")" == "$REPO"/* ]]; then
            rm "$target"
            echo "削除: ${target}（リポジトリにない skill）"
        fi
    done
}

# ~/.claude/skills が dotfiles へのリンクなら、中身ごと普通のフォルダーに戻す
CLAUDE_SKILLS="$HOME/.claude/skills"
DOTFILES_SKILLS="$HOME/dotfiles/claude/skills"
if [[ -L "$CLAUDE_SKILLS" && "$(readlink "$CLAUDE_SKILLS")" == "$DOTFILES_SKILLS" ]]; then
    rm "$CLAUDE_SKILLS"
    echo "解除: $CLAUDE_SKILLS -> $DOTFILES_SKILLS"
fi
if [[ ! -e "$CLAUDE_SKILLS" && ! -L "$CLAUDE_SKILLS" && -d "$DOTFILES_SKILLS" ]]; then
    mkdir -p "$HOME/.claude"
    mv "$DOTFILES_SKILLS" "$CLAUDE_SKILLS"
    echo "移動: $DOTFILES_SKILLS -> $CLAUDE_SKILLS"
fi

link_skills "$CLAUDE_SKILLS"

# Codex は、使っている PC でだけリンクする
if [[ -d "$HOME/.codex" ]]; then
    link_skills "$HOME/.agents/skills"
fi
