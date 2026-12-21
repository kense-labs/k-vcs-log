namespace vcs_log;

import std;
import .internal.vcs_log_core;

struct LogResult {
    ok:      bool = false,
    rc:      i64  = 0,
    emitted: i64  = 0,
    visited: i64  = 0,
}

inline fn log_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_head_or_limit"; }
    if rc == 2 { return "commit_parent_cycle_detected"; }
    return "unknown_error";
}

inline fn walk_history(parents: const i64[:], is_merge: const bool[:], head: i64, max_count: i64, no_merges: bool) -> LogResult {
    let n = parents.len;
    if n == 0 || n > 8 || is_merge.len != n || head < 0 || head >= n || max_count <= 0 {
        return LogResult { ok: false, rc: 1, .. };
    }
    var cur = head;
    var seen: i64 = 0;
    var vis:  i64 = 0;
    var emit: i64 = 0;
    while cur >= 0 && emit < max_count {
        if cur >= n || vcs_log_core::bit_seen(seen, cur) {
            return LogResult { ok: false, rc: 2, emitted: emit, visited: vis };
        }
        seen = seen | (1 << cur);
        vis += 1;
        if !no_merges || !is_merge[cur] {
            emit += 1;
        }
        cur = parents[cur];
    }
    return LogResult { ok: true, rc: 0, emitted: emit, visited: vis };
}
