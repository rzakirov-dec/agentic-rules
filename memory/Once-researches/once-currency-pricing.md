---
name: once-currency-pricing
description: "How Once prices work across currencies (web nominal parity, app USD→stores, FX regulation) and what olap_purchases price/priceusd mean"
metadata:
  node_type: memory
  type: reference
  originSessionId: 878c8383-7d7a-47fc-b07f-f5bdb8dad8d4
  modified: 2026-11-06T15:04:27.325Z
---

Checked 2026-11-06 (Kirill Nikonov asked about billing in regional currencies).

- Web (card/moto/noda/applepay/googlepay; cards before 2023): fixed price points per currency, USD=EUR=GBP=CHF nominal (19.99/29.99/71.99 premium, 11.99/29.99 gems), NZD/DKK own grid. Nominals unchanged 2022→2026 although EUR/USD moved 0.98→1.17. Web EUR since 2021-05, GBP/NZD/CHF/DKK since 2022-05/06, BRL since 2026-06.
- `sdg-rc-bi-ss.superset.olap_purchases`: `price` = local amount incl. VAT on web since Nov 2025 (spec 556, MOTO adds VAT by IP: EUR 19.99→23.99/24.19/24.39); `priceusd` = conversion at market rate (implied fx tracks EUR/GBP). `currency` is mixed case (eur vs EUR) — use UPPER().
- App: USD in stores, stores convert; fixed local prices for Asia (606) and BGN/CZK/HUF/PLN (593.1).
- FX regulation (Google Doc 1I0SFN0DeX_EPWQmldSxaarBwYtPx7oMrxZI7CkORB8U; Confluence «Цены» links an older copy 1EDu1mk… that returns 403): bot watches 3-year historical minimum vs USD, trigger at −5% vs minimum or 10k+/month loss; Head of Financial Analysis → Head of Products decide; minimum reviewed yearly 15–30 Sept.
- Acceptance rate (checked 2026-11-06, Aug–Oct 2026): MSSQL `dwh.Usr.Moto2_Moto_PaymentRequests` (currency, customerinfo_ipcountry, initiator, status Done/Failed) + `Moto2_Moto_Transactions` (bank-level Settled/Declined, iincountry, gatewaytype; join on PaymentRequestId). Europe pays almost only EUR (no in-Europe USD control; eurozone paid USD only Mar–Aug 2023 on old processor, no attempt data). EU cards EUR AR 36% vs US/CA/AU USD 28% (Checkout, customer); user-day pay success Europe 73% vs US/CA/AU 58% → no Joi-like EUR penalty. Decta gateway AR is ~5–15% for everyone.
- Confluence sources: SPEC «Цены» 21914071, 532, 556, 593.1, 606.
