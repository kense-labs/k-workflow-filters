import std;
import workflow_filters from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for bi in 0..4 {
        for pi in 0..3 {
            for ei in 0..2 {
                let br = if bi == 0 { "main" } else if bi == 1 { "feat/a" } else if bi == 2 { "feat/wip" } else { "" };
                let exc = if ei == 1 { "feat/wip" } else { "" };
                let path = if pi == 0 { "src/a.k" } else if pi == 1 { "docs/a.md" } else { "" };
                let exp = bi < 3 && pi < 2;
                let want_tr = exp && (bi == 1 || bi == 2) && !(ei == 1 && bi == 2) && pi == 0;
                let r = workflow_filters::match_trigger(br, "feat/*", exc, path, "src/*");
                let post = if exp { r.rc == 0 && r.triggered == want_tr } else { r.rc == 1 && !r.triggered };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
