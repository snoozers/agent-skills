# agent-skills

自作の [Agent Skills](https://agentskills.io) の正本。Claude Code と Codex で使う。

| skill | 内容 |
|---|---|
| [`doc-refine`](doc-refine/SKILL.md) | 文書を整理し、AI どうしのレビューと修正を、指摘がなくなるまで繰り返す |
| [`git-commit`](git-commit/SKILL.md) | ステージした変更から、日本語のコミットを作る（Claude Code 用） |

## 使い方

使う PC に clone し、使う skill だけをリンクする。更新は `git pull`。

```bash
git clone git@github.com:snoozers/agent-skills.git ~/agent-skills

# Claude Code
mkdir -p ~/.claude/skills
ln -s ~/agent-skills/doc-refine ~/.claude/skills/doc-refine

# Codex
mkdir -p ~/.agents/skills
ln -s ~/agent-skills/doc-refine ~/.agents/skills/doc-refine
```

リンク先に同じ名前のフォルダーがあるときは、先に退避する（あるまま打つと、その中にリンクができる）。
