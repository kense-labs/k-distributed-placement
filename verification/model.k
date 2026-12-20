import std;
import distributed_placement from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let caps: i64[3] = [4, 2, 3];
    let zns:  i64[3] = [1, 2, 2];
    var idx: i64 = 0;
    for need in 0..6 {
        for fz in 0..4 {
            var bi: i64 = -1;
            var bc: i64 = -1;
            if need > 0 {
                for i in 0..3 {
                    if caps[i] >= need && zns[i] != fz && caps[i] > bc { bc = caps[i]; bi = i; }
                }
            }
            let exp = need > 0 && bi >= 0;
            let r = distributed_placement::choose_host(caps[..], zns[..], 3, need, fz);
            let post = if exp { r.rc == 0 && r.host_idx == bi && r.rem_cap == (bc - need) } else { r.rc > 0 && r.host_idx == -1 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
