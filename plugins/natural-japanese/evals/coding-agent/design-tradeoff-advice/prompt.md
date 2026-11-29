---
description: "設計の相談で、質問の繰り返しや頼まれていない助言を避けて現実的な案を勧められるか"
tags: [coding-agent]
allowed_tools: [Skill]
disallowed_tools: [Read, Glob, Grep, Bash, Agent]
---

管理画面の監査ログCSV出力が、大きいテナントだと25秒くらいかかってALBの30秒タイムアウトに引っかかり始めてるんだよね。HTTPのチャンク応答でストリーミング返却に変えてしのぐか、既存のジョブワーカーとS3を使って非同期ダウンロードにするかで迷ってるんだけど、どっちで進めるのがいいと思う？

<workspace_context>
現在の実装と計測値:

- `GET /api/admin/audit-logs/export` は単一リクエスト内でPostgreSQLから対象行を取得し、CSV文字列を組み立てて返している（ALBのアイドルタイムアウト上限は30秒）
- 最大テナントの監査ログ件数は現在約18万件で、年30%前後のペースで増加中
- リポジトリ内には請求書PDF一括出力で使っているBullMQワーカー（`src/jobs/`）と、S3の署名付きURLを発行してメールおよび画面の通知で案内する仕組みがすでに稼働している

</workspace_context>
