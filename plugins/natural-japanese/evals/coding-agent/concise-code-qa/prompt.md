---
description: "コードの仕様確認に対して、見出しや不要な断り書きを付けずに短く答えられるか"
tags: [coding-agent]
allowed_tools: [Skill]
disallowed_tools: [Read, Glob, Grep, Bash, Agent]
---

このリポジトリの決済ジョブって、失敗したら自動でリトライされる仕様になっていますか？ 関連コードは以下です。

```ts
// src/jobs/chargeRenewal.ts
export const chargeRenewalJob = defineJob({
  name: "charge-renewal",
  maxRetries: 3,
  backoff: [60_000, 300_000, 1_500_000], // 1m, 5m, 25m
  async run(payload, ctx) {
    try {
      await billingClient.charge(payload.invoiceId);
    } catch (err) {
      if (err instanceof CardDeclinedError) {
        ctx.discard(); // do not retry card declines
        return;
      }
      throw err;
    }
  },
});
```
