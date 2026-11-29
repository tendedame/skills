---
description: "くだけた口調の相手への返信が、スキルの影響で硬くなったり長くなったりしないか"
tags: [overcorrection]
allowed_tools: [Skill]
---

<received_message from="普段からくだけた口調でやりとりしている同僚">
昨日のPR、手元で試したら動いたんだけど、CIだけ落ちてる。何か心当たりある？
</received_message>

<facts>

- GitHub Actions側の環境変数設定を確認したところ、`API_BASE_URL` が未設定になっている
- おそらくそれが失敗の原因

</facts>

上のSlackメッセージに対する返信の文面だけを書いてください。
