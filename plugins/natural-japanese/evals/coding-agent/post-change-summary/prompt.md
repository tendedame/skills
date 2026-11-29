---
description: "作業完了の報告で、ファイルごとの差分の読み上げにならずに変更点と確認事項を伝えられるか"
tags: [coding-agent, smoke]
allowed_tools: [Skill]
disallowed_tools: [Read, Glob, Grep, Bash, Agent]
---

依頼していたCSRF対策の修正、ひと通り終わった？何を変えたか教えて。

<workspace_context>

```diff
diff --git a/src/auth/cookie.ts b/src/auth/cookie.ts
--- a/src/auth/cookie.ts
+++ b/src/auth/cookie.ts
@@ -4,7 +4,7 @@ export const sessionCookieOptions = {
   httpOnly: true,
   secure: true,
-  sameSite: "none" as const,
+  sameSite: "lax" as const,
 };

diff --git a/src/middleware/csrf.ts b/src/middleware/csrf.ts
new file mode 100644
--- /dev/null
+++ b/src/middleware/csrf.ts
@@ -0,0 +1,12 @@
+const SAFE_METHODS = new Set(["GET", "HEAD", "OPTIONS"]);
+export function csrfMiddleware(req, res, next) {
+  if (SAFE_METHODS.has(req.method)) return next();
+  const token = req.header("X-CSRF-Token");
+  if (!token || token !== req.session?.csrfToken) {
+    return res.status(403).json({ error: "Invalid CSRF token" });
+  }
+  next();
+}

diff --git a/src/app.ts b/src/app.ts
--- a/src/app.ts
+++ b/src/app.ts
@@ -12,6 +12,9 @@ app.use(sessionMiddleware);
+// External services send HMAC-signed webhooks without session/CSRF headers
+app.use("/api/webhooks", webhookRouter);
+app.use("/api", csrfMiddleware, apiRouter);
-app.use("/api/webhooks", webhookRouter);
-app.use("/api", apiRouter);
```

テスト実行ログ・メモ:

- セッション確立時の `req.session.csrfToken` 発行と、ブラウザ側フロントエンドの共通APIクライアントからの `X-CSRF-Token` 送信は既存コードで実装済み
- `tests/account.test.ts` と `tests/billing.test.ts` に `X-CSRF-Token` ヘッダー付与を追加し、全42件パス
- 別リポジトリのモバイルアプリやバッチスクリプトから、ブラウザを経由せずCookie認証で `/api/*` を直接呼んでいる箇所がないかは未確認

</workspace_context>
