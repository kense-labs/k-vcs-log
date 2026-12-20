import std;
import vcs_log from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for cyc in 0..2 {
        for nm_i in 0..2 {
            for mc in 0..4 {
                let p: i64[3]  = [if cyc == 1 { 2 } else { -1 }, 0, 1];
                let m: bool[3] = [false, true, false];
                let nm = nm_i == 1;
                // From head=2: visits 2(non-merge), 1(merge), 0(non-merge), then -1 (or 2 if cyc)
                let avail = if nm { 2 } else { 3 };
                let hits_cyc = cyc == 1 && mc > avail;
                let exp = mc > 0 && !hits_cyc;
                let want_e = if mc < avail { mc } else { avail };
                let r = vcs_log::walk_history(p[..], m[..], 2, mc, nm);
                let post = if exp { r.rc == 0 && r.emitted == want_e } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
