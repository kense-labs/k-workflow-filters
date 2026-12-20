namespace workflow_filters_core;

import std;

fn glob_match(val: const u8[:], pat: const u8[:]) -> bool {
    if pat == "*" { return true; }
    if ends_with(pat, "*") {
        return starts_with(val, pat[0..(pat.len - 1)]);
    }
    return val == pat;
}
