import std;
import distributed_placement from "..";

fn main() {
    let caps: i64[3] = [10, 6, 8];
    let zns:  i64[3] = [1, 2, 2];
    // zone 1 forbidden -> picks host 2 (cap 8 > 6)
    let r = distributed_placement::choose_host(caps[..], zns[..], 3, 5, 1);
    assert(r.ok && r.host_idx == 2 && r.rem_cap == 3);

    let none = distributed_placement::choose_host(caps[..], zns[..], 3, 9, 1);
    assert(!none.ok && none.rc == 2);
    assert(distributed_placement::placement_diagnostic(none.rc) == "no host satisfies capacity and anti-affinity zone constraints");
    // edge coverage
    let inv = distributed_placement::choose_host(caps[..], zns[..], 0, 5, 1);
    assert(!inv.ok && inv.rc == 1 && distributed_placement::placement_diagnostic(inv.rc) == "invalid host list or capacity requirement");
    print("E2E OK");
}
