namespace vcs_log_core;

import std;

inline fn bit_seen(mask: i64, id: i64) -> bool {
    return ((mask >> id) & 1) != 0;
}
