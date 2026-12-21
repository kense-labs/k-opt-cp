namespace opt_cp;

import std;
import .internal.opt_cp_core;

struct DomainPair {
    ok:   bool = false,
    rc:   i64  = 0,
    x_lo: i64  = 0,
    x_hi: i64  = 0,
    y_lo: i64  = 0,
    y_hi: i64  = 0,
}

inline fn cp_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid initial variable domain"; }
    return "domain wipeout: constraint unsatisfiable";
}

// Arc-consistency propagation for x + y == target
inline fn propagate(x_lo: i64, x_hi: i64, y_lo: i64, y_hi: i64, target: i64) -> DomainPair {
    if x_lo > x_hi || y_lo > y_hi {
        return DomainPair { ok: false, rc: 1, .. };
    }
    let nx_lo = opt_cp_core::max_i(x_lo, target - y_hi);
    let nx_hi = opt_cp_core::min_i(x_hi, target - y_lo);
    let ny_lo = opt_cp_core::max_i(y_lo, target - nx_hi);
    let ny_hi = opt_cp_core::min_i(y_hi, target - nx_lo);
    if nx_lo > nx_hi || ny_lo > ny_hi {
        return DomainPair { ok: false, rc: 2, .. };
    }
    return DomainPair { ok: true, rc: 0, x_lo: nx_lo, x_hi: nx_hi, y_lo: ny_lo, y_hi: ny_hi };
}
