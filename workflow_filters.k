namespace workflow_filters;

import std;
import .internal.workflow_filters_core;

struct FilterOut {
    ok:        bool = false,
    rc:        i64  = 0,
    triggered: bool = false,
}

fn filters_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_branch_or_pattern"; }
    return "unknown_error";
}

fn match_trigger(branch: const u8[:], inc_branch: const u8[:], exc_branch: const u8[:], changed_path: const u8[:], inc_path: const u8[:]) -> FilterOut {
    if branch.len == 0 || inc_branch.len == 0 || changed_path.len == 0 || inc_path.len == 0 {
        return FilterOut { ok: false, rc: 1, triggered: false };
    }
    let br_ok = workflow_filters_core::glob_match(branch, inc_branch);
    let excluded = exc_branch.len > 0 && workflow_filters_core::glob_match(branch, exc_branch);
    let path_ok = workflow_filters_core::glob_match(changed_path, inc_path);
    let triggered = br_ok && !excluded && path_ok;
    return FilterOut { ok: true, rc: 0, triggered: triggered };
}
