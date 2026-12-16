---
name: once-funnels-paywall
description: Once product funnels in Superset (dashboard 24) — Paywall & Purchase redesign status and empirical paywall facts (Nov 2026)
metadata:
  node_type: memory
  type: project
  originSessionId: 754cc53e-c7ea-45af-a3fd-6757df2e4a4c
  modified: 2026-11-03T22:29:42.496Z
---

Project docs: `once_frontend_analytics/HANDOFF.md` (entry point), ROADMAP.md, SUPERSET_METRICS.md, sql/04_once_paywall_journey.sql (dataset 8395). Discovery tab is done; ROADMAP §11 statuses are stale. CR2 by registration already lives on the Overview tab — don't duplicate it on the Paywall tab.

Empirical checks 2026-11-03 (Once, weeks 2026-10-19..11-01, quick scratch queries, not committed):
- ~99.6% of membership/regular purchases (first and repeat) have a compatible paywall show ≤30m before; 24h window adds ~0.2pp → 30m is enough for attribution.
- `recurring_payment` (~8% revenue) has no UI before it → exclude from paywall funnel, keep in total revenue.
- Repeat `regular` = ~72% of revenue; first purchases ≈90% membership.
- Coins-paywall viewers mix: ~28% prior payers with weekly user CR ~37% vs non-payers ~1–4% → status at show (non-payer/payer) must be a dimension.
- Shows per viewer per week 4–11 → user-level CR, not show-level.
- ~100% of buyers chose an option first → strict funnel loses nothing.
- `purchase-checkout-button-pressed` fires together with the choice (no extra info); web `custom_checkout_*` has pay_click/error steps (errors 2–8% of web viewers).
- `paywall_premium_showed` (1.6M/4w) fires within 5s of 95% of app membership shows — companion event, not a separate paywall; meaning unconfirmed.

Checkout/payment path (checked 2026-11-03, week 10-26..11-01):
- Custom checkout (`custom_checkout_shown/pay_click/error`, payload purchaseType, package, paymentMethod card/applepay/googlepay/convrt/payermax, errorReason) exists on web only. ~61% of manual web Moto successes follow a pay_click; the rest go via One Click or other paths.
- `errorReason` is free text (80+ values, some with order ids) → needs grouping: user cancel (popup_closed), issuer decline (payment_rejected ~38%, generic), funds/limits, fraud/risk, technical (polling/submit/apm errors), wallet "Failed to complete external" (meaning unconfirmed).
- Backend `sdg-rc-vanguard.emart.annals_event_np` (payload under `raw_params_json.Activity`): `event.credits.mall.receipt.exchanged` (Method apple/google/moto, Auto, IsFirstPurchase) = success; `event.exo.moto.payment.failed` (Status=rejected, OneClick flag, no reason) = web failure. One Click failures ~680/week have no frontend reason → reasons only in MSSQL Moto2 tables ([[oneclick-wallet-gap]]).
- App store path: no attempt/cancel/error events after the choice → app funnel ends at choice → purchase.
Build status 2026-11-03: user confirmed payer-status split, user-level unit, 30m window. New SQL written and validated on week 10-26..11-01 (not yet in Superset): `sql/08_once_paywall_purchase_funnel.sql` (show × step, `is_show_row`), `sql/09_once_paywall_checkout_session.sql` (web checkout session grain; Pay-click grain rejected — 44–78% of no-result clicks are re-clicks within 10s). Plan agreed: new datasets next to 8395, build charts in a draft tab, swap on dashboard 24 only after user OK, old dataset deleted only on OK. Cost fix 2026-11-04 (user chose sandbox first, DE later when schema is stable): table `sdg-growth-rc-colab-enterprice.once_frontend_analytics.once_paywall_events` (partition date, cluster eventtype,user_id; 21 monetization event types, p_* payload fields), backfilled from 2026-08-20; scheduled query `once_paywall_events_daily` 06:30 UTC reloads last 3 days (DTS config 6aecdcd8-0000-2624-a162-088bc876ec01, owner SA abonce@..., created via DTS REST — no gcloud/bq CLI locally). 08/09 now read it: 5.6 GiB/week vs 115. Superset DB 81 can read it (checked via /api/v1/sqllab/execute/). Validation trick: BQ script with CREATE TEMP TABLE of the narrow event set, then run both datasets on it (one ~120 GiB scan).

Superset 2026-11-04: datasets 9393 (PurchaseFunnel) / 9392 (CheckoutSession) with saved metrics; draft tab TAB-PW2-DRAFT on dashboard 24 with charts 40941–40949; snapshot in once_frontend_analytics/superset_backups/. Gotchas: Superset's sqlglot rewrites `STRUCT(..., a = 1)` into a named field → always alias struct fields; native filters keep explicit `chartsInScope` lists, so new charts must be appended (mirrored the old paywall charts' filters); the global Timestamp filter did not cover Funnels (draft) — old paywall charts always query the full range; charts below the fold only render after scrolling; CSRF token must be re-fetched after navigation. Trigger-level CR must use one-show attribution: my early "any show in 30m" trigger numbers (onboarding 5.0% purchase) were inflated; dataset gives 1.4%.

Redesign 2026-11-05 (user feedback: exec-readable, see [[feedback-exec-dashboards]]): status table 40946 on dataset 9448 (SQL 10 WeeklyHealth: last ISO week vs 8-week mean±SD, 🟢/🟡(−1..−2 SD)/🔴(≤−2 SD), excluded from all native filters), then per-section driver charts (≤2 lines each) and horizontal trigger/error bars. Gotchas: Superset collapses '%%' to '%' in SQL literals (use CONCAT); custom label_colors are ignored on dashboard 24 (googleCategory20c gives two blues) → keep ≤2 series per line chart; PUT json_metadata label_colors gets overwritten by the frontend, use /api/v1/dashboard/24/colors.

2026-11-11 additions (user asked for check/revenue by trigger and Gems/Membership split): charts 41833 First Purchase Avg Check by Trigger, 41834/41835 First/Repeat Purchase Revenue by Trigger (weekly, top-4 + Others), 40944 → Revenue per Viewer by Trigger | Payers, Gems; native filter NATIVE_FILTER-pw2type (Paywall Type). Facts (4 wks 12.10–08.11): paywall revenue = 77% payer Gems, 20% non-payer Membership; send-message 57%, manual 23%; first check Membership $25–28 vs Gems $16–20 (trigger check gaps = type mix); non-payer CR Membership 4.4% vs Gems 1.7% on send-message; payers 3.4 Gems purchases/buyer per 4 wks → user CR hides frequency, use revenue per viewer. Gotchas: bar chart with groupby sorts categories alphabetically → use per-type SQL metrics + x_axis_sort instead; 4–5 series render in distinct colors (blue/green/red/orange/purple), so the "≤2 lines" rule was too strict.

**Why:** the user is redesigning Paywall & Purchase metrics; these facts settle 24h-vs-30m and denominator debates.
**How to apply:** spec of record since 2026-11-03 is ROADMAP.md §9 (UX funnel by platform, trigger split, web Payment Success Rate, frontend errorReason groups, dev questions §9.8). User decisions 2026-11-03: trigger breakdown required; app funnel stops at choice → purchase; v1 errors from frontend only, Moto2/backend codes later after dev answers. Still unconfirmed: payer-status split, user-level unit, 30m window. Confluence REVIEW catalog of front events: page 1395589126; Moto form spec 623: page 851116036 (requested only shown / pay click / error).
