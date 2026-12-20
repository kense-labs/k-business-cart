namespace business_cart_core;

import std;

fn valid_qty(q: i64) -> bool {
    return q >= 0 && q <= 10000;
}
