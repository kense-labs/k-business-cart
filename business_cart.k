namespace business_cart;

import std;
import .internal.business_cart_core;

struct CartItem {
    sku:            i64 = 1,
    qty:            i64 = 0,
    last_merge_seq: i64 = 0,
}

struct MergeResult {
    ok:        bool = false,
    rc:        i64  = 0,
    qty_after: i64  = 0,
    capped:    bool = false,
}

inline fn cart_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_cart_quantity_or_cap"; }
    return "replayed_cart_merge_seq";
}

inline fn merge_cart(item: CartItem&, guest_qty: i64, merge_seq: i64, max_per_sku: i64) -> MergeResult {
    if !business_cart_core::valid_qty(guest_qty) || max_per_sku <= 0 {
        return MergeResult { ok: false, rc: 1, qty_after: item.qty, capped: false };
    }
    if merge_seq <= item.last_merge_seq {
        return MergeResult { ok: false, rc: 2, qty_after: item.qty, capped: false };
    }
    var merged = item.qty + guest_qty;
    let was_capped = merged > max_per_sku;
    if merged > max_per_sku { merged = max_per_sku; }
    item.qty = merged;
    item.last_merge_seq = merge_seq;
    return MergeResult { ok: true, rc: 0, qty_after: item.qty, capped: was_capped };
}
