import std;
import opt_cp from "..";

fn main() {
    let r = opt_cp::propagate(0, 10, 3, 5, 7);
    assert(r.ok && r.x_lo == 2 && r.x_hi == 4 && r.y_lo == 3 && r.y_hi == 5);

    let bad = opt_cp::propagate(0, 2, 0, 2, 10);
    assert(!bad.ok && bad.rc == 2);
    assert(opt_cp::cp_diagnostic(bad.rc) == "domain wipeout: constraint unsatisfiable");

    let tight = opt_cp::propagate(0, 5, 0, 5, 10);
    assert(tight.ok && tight.x_lo == 5 && tight.x_hi == 5 && tight.y_lo == 5 && tight.y_hi == 5);
    print("E2E OK");
}
