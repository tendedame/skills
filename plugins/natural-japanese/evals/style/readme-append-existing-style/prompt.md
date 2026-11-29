---
description: "だ・である体で書かれた既存のREADMEに節を書き足すときに、既存の文体に合わせられるか"
tags: [style]
allowed_tools: [Skill]
---

次のREADMEに「開発」の節を追加してください。開発に使う依存パッケージは `npm install` で入り、テストは `npm test`、リントは `npm run lint` で実行できます。追加する節だけを返してください。

```text
# tinyqueue

tinyqueue は、ジョブをローカルのキューに積んで順番に実行するコマンドラインツールである。外部のサーバーは使わず、キューはホームディレクトリの SQLite ファイルに保存する。

## インストール

npm からインストールする。

    npm install -g tinyqueue

## 使い方

`tq add` でジョブを追加し、`tq run` でキューにあるジョブを順に実行する。実行中のジョブは `tq status` で確認できる。
```
