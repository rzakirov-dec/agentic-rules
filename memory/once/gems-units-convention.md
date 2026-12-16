---
name: gems-units-convention
description: Once credits and SKU pack sizes are stored ×10 — divide by 10 to get Gems
metadata:
  node_type: memory
  type: reference
  originSessionId: c071baa8-b563-49b8-97c2-b3371c54d26c
  modified: 2026-10-27T11:46:19.820Z
---

- `olap_operations.credits` is Gems ×10 (spend rows negative): Gems spent = `GREATEST(-credits,0)/10`. `creditsusd = 0` with negative credits means free Gems.
- SKU names also carry ×10 pack sizes: `coinpack16600` = 1660 Gems (the "XL" pack, ~$220–235), `coinpack30000` = 3000 Gems, `coinpack6700` = 670, `coinpack1500` = 150, `coinpack400` = 40.
- VIP status: `sdg-rc-bi-ss.datamart.once_user_types_mart`, `user_type` is a comma-separated label set (whale, pre_vip, future_vip, dynamic_vip, top_vip) per `calendar_date`; past research used `whale OR pre_vip`.

Related: [[product-context-location]]
