# skills

Claude Code・Codexのプラグインや、[apm](https://github.com/microsoft/apm)のパッケージとして使えるAgent Skillsです。

## スキル

[`natural-japanese`](plugins/natural-japanese/skills/natural-japanese/SKILL.md) は、翻訳調の構文や「適切に」「〜の担保」といった具体性のない表現、見出し・箇条書きの乱用、作業順のなぞり書きを抑え、相手と共有している前提や媒体に合った自然な日本語を書くためのスキルです。コーディング中の報告・相談をはじめ、PRの説明、設計書、チャット、メールの作成や手直しで自動的に読み込まれます。

## インストール

### Claude Code

```bash
claude plugin marketplace add tendedame/skills
claude plugin install natural-japanese@tendedame-skills
```

### Codex

```bash
codex plugin marketplace add tendedame/skills
codex plugin add natural-japanese@tendedame-skills
```

### apm

```bash
apm install tendedame/skills/plugins/natural-japanese
```

## 更新

| ツール | コマンド |
| --- | --- |
| Claude Code | `claude plugin marketplace update tendedame-skills && claude plugin update natural-japanese@tendedame-skills` |
| Codex | `codex plugin marketplace upgrade tendedame-skills` |
| apm | `apm update` |
