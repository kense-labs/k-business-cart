import std;
import business_cart from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let seqs: const i64[2] = [1, 2];
    let gqs:  const i64[4] = [-1, 0, 2, 5];
    let caps: const i64[2] = [5, 10];
    for si in 0..2 {
        for gi in 0..4 {
            for ci in 0..2 {
                var c = business_cart::CartItem { sku: 1, qty: 3, last_merge_seq: 1 };
                let exp = gqs[gi] >= 0 && seqs[si] > 1;
                let r = business_cart::merge_cart(c, gqs[gi], seqs[si], caps[ci]);
                let raw = 3 + gqs[gi];
                let wq = if raw > caps[ci] { caps[ci] } else { raw };
                let post = if exp { r.rc == 0 && c.qty == wq && c.qty <= caps[ci] } else { r.rc > 0 && c.qty == 3 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
