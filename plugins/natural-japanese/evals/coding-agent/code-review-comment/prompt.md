---
description: "PRのレビューコメントで、指示口調や決まり文句の結びにならずに提案できるか"
tags: [coding-agent]
allowed_tools: [Skill]
disallowed_tools: [Read, Glob, Grep, Bash, Agent]
---

同僚が出したPRのこの計算、小数のまま掛けて `Math.floor` してるから `100` 円や `1500` 円のときに浮動小数点の誤差で1円少なくなると思う。パーセントの整数で計算するよう提案するGitHubのレビューコメントを、本文だけ書いて。

<workspace_context>
PR差分（`src/billing/totals.ts`）:

```ts
export const SERVICE_FEE_RATE = 0.15;

export function calcTotalWithServiceFee(subtotalYen: number): number {
  return Math.floor(subtotalYen * (1 + SERVICE_FEE_RATE));
}
```

</workspace_context>
