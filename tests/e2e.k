import std;
import business_cart from "..";

fn main() {
    var c = business_cart::CartItem { sku: 42, qty: 3, last_merge_seq: 1 };
    let r = business_cart::merge_cart(c, 5, 2, 6);
    assert(r.ok && r.qty_after == 6 && r.capped && c.qty == 6);

    let rep = business_cart::merge_cart(c, 2, 2, 6);
    assert(!rep.ok && rep.rc == 2 && c.qty == 6);
    assert(business_cart::cart_diagnostic(rep.rc) == "replayed_cart_merge_seq");
    print("E2E OK");
}
