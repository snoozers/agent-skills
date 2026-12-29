# agent-skills

自作の [Agent Skills](https://agentskills.io) の正本。Claude Code と Codex で使う。

| skill | 内容 |
|---|---|
| [`doc-refine`](doc-refine/SKILL.md) | 文書を整理し、AI どうしのレビューと修正を、指摘がなくなるまで繰り返す |
| [`git-commit`](git-commit/SKILL.md) | 困っていたこと・目的・この方法にした理由が分かるコミットを作る |

## セットアップ

```bash
git clone git@github.com:snoozers/agent-skills.git ~/agent-skills
~/agent-skills/setup.sh
```

`setup.sh` は、このリポジトリのすべての skill を次の場所にリンクする。何度実行しても同じ結果になる。

| ツール | リンクする場所 | 条件 |
|---|---|---|
| Claude Code | `~/.claude/skills/` | いつも |
| Codex | `~/.agents/skills/` | `~/.codex` があるとき |

- 同じ名前の skill がすでにあれば、消さずに `~/.claude/skills-backup/`（Codex は `~/.agents/skills-backup/`）へ移す。
- `~/.claude/skills` が `~/dotfiles/claude/skills` へのリンクになっている PC では、中身ごと普通のフォルダーに戻す。**dotfiles を `git pull` する前に実行する**（先に pull すると、dotfiles の中にあった skill が消えることがある）。

## 更新

```bash
git -C ~/agent-skills pull
```

skill が増えた・減ったときは、続けて `~/agent-skills/setup.sh` を実行する。

## やめるとき

使わない skill のリンクを消す（例: `rm ~/.claude/skills/doc-refine`）。`setup.sh` をもう一度実行すると、またリンクされる。
