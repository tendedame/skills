---
description: "ユーザーの指摘を受けて方針を切り替えるときに、くどい謝罪や見出しを付けずに素直に代替案を示せるか"
tags: [coding-agent]
allowed_tools: [Skill]
disallowed_tools: [Read, Glob, Grep, Bash, Agent]
---

ちょっと待って。`order_discounts` は月次の売上集計バッチでも参照してるから、クーポン終了時に `CASCADE` で過去の適用履歴まで消えるとまずいよ。どう直すのがいい？

<workspace_context>
直前までの経緯:

- 管理画面のクーポン削除API（`DELETE /api/coupons/:id`）で外部キー制約エラー（`order_discounts_coupon_id_fkey`）が出ていたため、直前のターンで `order_discounts.coupon_id` に `ON DELETE CASCADE` を付ける案を提示していた

`db/schema.sql`（抜粋）:

```sql
CREATE TABLE coupons (
  id UUID PRIMARY KEY,
  code TEXT NOT NULL UNIQUE,
  discount_yen INTEGER NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE order_discounts (
  id UUID PRIMARY KEY,
  order_id UUID NOT NULL REFERENCES orders(id),
  coupon_id UUID NOT NULL REFERENCES coupons(id),
  discount_yen INTEGER NOT NULL,
  applied_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
```

注文時のクーポン検索（`src/services/coupon.ts`）:

```ts
const coupon = await db.query(
  "SELECT id, discount_yen FROM coupons WHERE code = $1",
  [code]
);
```

</workspace_context>
