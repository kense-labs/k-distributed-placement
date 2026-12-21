namespace distributed_placement;

import std;
import .internal.distributed_placement_core;

struct Placement {
    ok:       bool = false,
    rc:       i64  = 0,
    host_idx: i64  = -1,
    rem_cap:  i64  = 0,
}

inline fn placement_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid host list or capacity requirement"; }
    return "no host satisfies capacity and anti-affinity zone constraints";
}

inline fn choose_host(free_cap: const i64[:], zones: const i64[:], n: i64, need: i64, forbid_zone: i64) -> Placement {
    if n <= 0 || n > free_cap.len || n > zones.len || !distributed_placement_core::valid_need(need) {
        return Placement { ok: false, rc: 1, host_idx: -1, rem_cap: 0 };
    }
    var best_i: i64 = -1;
    var best_c: i64 = -1;
    for i in 0..n {
        if free_cap[i] >= need && zones[i] != forbid_zone {
            if free_cap[i] > best_c {
                best_c = free_cap[i];
                best_i = i;
            }
        }
    }
    if best_i < 0 {
        return Placement { ok: false, rc: 2, host_idx: -1, rem_cap: 0 };
    }
    return Placement { ok: true, rc: 0, host_idx: best_i, rem_cap: best_c - need };
}
