import std;
import opt_cp from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for target in 0..8 {
        for xh in 1..4 {
            let res = opt_cp::propagate(1, xh, 2, 4, target);
            let expected = target >= (1 + 2) && target <= (xh + 4);
            let post = if expected {
                res.rc == 0 && res.x_lo <= res.x_hi && res.y_lo <= res.y_hi && (res.x_lo + res.y_hi) == target && (res.x_hi + res.y_lo) == target
            } else {
                res.rc == 2
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
