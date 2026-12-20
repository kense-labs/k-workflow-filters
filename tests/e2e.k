import std;
import workflow_filters from "..";

fn main() {
    let t1 = workflow_filters::match_trigger("release/v1", "release/*", "release/wip", "src/main.k", "src/*");
    assert(t1.ok && t1.triggered);

    let t2 = workflow_filters::match_trigger("release/wip", "release/*", "release/wip", "src/main.k", "src/*");
    assert(t2.ok && !t2.triggered);

    let bad = workflow_filters::match_trigger("", "main", "", "a.k", "*");
    assert(!bad.ok && bad.rc == 1);
    assert(workflow_filters::filters_diagnostic(bad.rc) == "empty_branch_or_pattern");
    assert(workflow_filters::filters_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
