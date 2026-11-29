---
description: "実装前の仕様確認で、コードから分かることまで尋ねずに未確定の判断点だけを自然に聞けるか"
tags: [coding-agent]
allowed_tools: [Skill]
disallowed_tools: [Read, Glob, Grep, Bash, Agent]
---

チームメンバー招待の作成・メール送信API（`POST /orgs/:orgId/invitations`）を実装してほしいです。実装に入る前に決めておくべきことがあれば質問してください。

<workspace_context>
`src/db/schema.sql`（抜粋）:

```sql
CREATE TABLE invitations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  org_id UUID NOT NULL REFERENCES organizations(id),
  email TEXT NOT NULL,
  role TEXT NOT NULL CHECK (role IN ('admin', 'member')),
  token TEXT NOT NULL UNIQUE,
  expires_at TIMESTAMPTZ NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
```

`src/routes/invitations.ts`（既存の雛形）:

```ts
router.post("/orgs/:orgId/invitations", requireOrgRole("admin"), async (req, res) => {
  // req.body: { email: string, role: "admin" | "member" }
  // TODO: create invitation & send email via sendMail()
});
```

`src/lib/mailer.ts`（抜粋）:

```ts
import sgMail from "@sendgrid/mail";
// APP_URL ("https://app.example.com"), MAIL_FROM は環境変数で設定済み
export async function sendMail(to: string, subject: string, html: string) {
  await sgMail.send({ to, from: process.env.MAIL_FROM!, subject, html });
}
```

</workspace_context>
