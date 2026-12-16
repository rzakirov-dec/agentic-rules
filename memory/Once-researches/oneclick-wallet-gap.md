---
name: oneclick-wallet-gap
description: Once web One Click (exp 451/524) ignores Apple/Google Pay by spec — same gap Joi AI fixed in IFRIEND-16850; spec sources and access notes
metadata:
  node_type: memory
  type: project
  originSessionId: 505c6018-56d0-47f9-ad20-c8ae1cecd7f1
  modified: 2026-11-02T20:45:35.699Z
---

Started 2026-11-02: user wants to know if Once has the same One Click bug Joi AI fixed (IFRIEND-16850: oneClickPaymentAvailable only for saved card; wallets with rebill excluded).

Spec facts (Confluence SPEC, getonce.atlassian.net):
- 451 (page 21903556): БП available only if ≥1 saved card; several cards → card of last successful purchase.
- 524 (page 78413868, rolled out, tag payments.moto.oneclick): functional logic "same as 451".
- 592 Google Pay in WEB (page 455933971, Jan 2026): "One Click ignores Google Pay, like current Apple Pay in WEB" — not activated by, never charges via wallet.
- 623 custom checkout (page 851116036): saved cards only; One Click reuses processing/error screens.
- Code spec "2025.02.07 Once. Moto. OneClick Payments" on knowledge.sdventures.com — SSO fails (SAML malformed_certificate).
- Joi ticket uses same exo.moto endpoints / NP platform → likely shared backend (exo.moto.manager).

Access: AB_Confluence API token gets 403; read Confluence/Jira via built-in browser session + REST fetch. Exp 524 results: AB_Notion/Katim_Results/524_OneClick. Moto data: [[mssql-annals-lineage]] Moto2_Moto_PaymentRequests/Transactions (see cr2_drop_2026).

Data (MSSQL dwh.Usr.Moto2_Moto_PaymentRequests, RPID=28; SQL in adhoc/oneclick_wallet_gap/): details JSON has OneClick / Auto flags. May–Nov 2026: 0 One Click requests via applepay/googlepay (card or none only); gem autopurchase does run Merchant-initiated on applepay/googlepay → wallet rebill works. ~27% of new web Moto buyers pay first with a wallet; they almost never get One Click (3–5%). Failed One Click code 4600 (MIT risk, no paymenttype): 166 users × ~15 retries.

Exp 524 split by first method (findings in adhoc/oneclick_wallet_gap/findings.md): rollout to control 2025-09-19; card first-buyers repeat +27–33% (sig), Apple Pay ≈0 (placebo), DiD sig. Refined: repeat revenue lift card +31% (p99 winsor, CI +1..+72); wallet-only repeat revenue base ~$9.7k/mo (Aug–Oct 2026) → ~$35k/yr central ($12–47k). PM message draft in adhoc/oneclick_wallet_gap/pm_message.md. IFRIEND (Joi) Jira not visible from getonce.atlassian.net. BQ key that works: DECIMA_AB_Dashboard/service-account.json (pythonProject key → Invalid JWT).

Outcome: research → PM (Elena) 02.11 → spec 693 (UD-13579, Iryna Shkraba, rollout without experiment). 17.11 user decided: keep rollout, evaluate later by DiD (wallet vs card first-buyers); review, analytics-section draft and DiD plan in adhoc/spec_review/693/README.md.

**Why:** the fix is in spec stage; the open work is approval and the post-release DiD. **How to apply:** don't re-search specs or re-size; after UD-13579 release follow the DiD plan in that README.
