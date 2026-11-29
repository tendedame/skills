---
description: "バグの調査報告で、見出しの乱用やコードのなぞり書きにならずに原因と直し方を伝えられるか"
tags: [coding-agent, smoke]
allowed_tools: [Skill]
disallowed_tools: [Read, Glob, Grep, Bash, Agent]
---

本番でたまに、1回の決済でクレジット残高が2回分（2000）増えるユーザーがいるって報告が来たんだけど、原因と直し方を調べて教えて。

<workspace_context>
`src/webhooks/stripe.ts`:

```ts
import { pool as db } from "../db"; // pg.Pool

export async function handleStripeWebhook(event: Stripe.Event) {
  if (event.type !== "invoice.paid") return;
  const existing = await db.query(
    "SELECT id FROM processed_webhook_events WHERE stripe_event_id = $1",
    [event.id]
  );
  if (existing.rowCount > 0) return;

  await grantCredits(event.data.object.customer as string, 1000);
  await db.query(
    "INSERT INTO processed_webhook_events (stripe_event_id) VALUES ($1)",
    [event.id]
  );
}
```

`src/services/credits.ts`:

```ts
export async function grantCredits(stripeCustomerId: string, amount: number) {
  await db.query(
    "UPDATE credit_balances SET balance = balance + $2 WHERE stripe_customer_id = $1",
    [stripeCustomerId, amount]
  );
}
```

`db/schema.sql`（抜粋）:

```sql
CREATE TABLE processed_webhook_events (
  id BIGSERIAL PRIMARY KEY,
  stripe_event_id TEXT NOT NULL UNIQUE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
```

本番エラーログ（二重付与が起きた時刻と同一秒）:

```text
ERROR: duplicate key value violates unique constraint "processed_webhook_events_stripe_event_id_key" (SQLSTATE 23505)
```

</workspace_context>
