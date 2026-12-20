import std;
import vcs_log from "..";

fn main() {
    // 2 -> 1 -> 0 -> -1; commit 1 is a merge
    let p: i64[3]  = [-1, 0, 1];
    let m: bool[3] = [false, true, false];
    let r1 = vcs_log::walk_history(p[..], m[..], 2, 10, true);
    assert(r1.ok && r1.emitted == 2 && r1.visited == 3);

    let cyc: i64[2]  = [1, 0];
    let cm:  bool[2] = [false, false];
    let e = vcs_log::walk_history(cyc[..], cm[..], 0, 10, false);
    assert(!e.ok && e.rc == 2);
    assert(vcs_log::log_diagnostic(e.rc) == "commit_parent_cycle_detected");
    assert(vcs_log::log_diagnostic(99) == "unknown_error");
    let e1 = vcs_log::walk_history(p[..], m[..], -1, 10, false);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
