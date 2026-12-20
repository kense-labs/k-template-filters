import std;
import template_filters from "..";

fn main() {
    var out = template_filters::FilterOut { .. };
    assert(template_filters::apply_filter("  <a> ", "trim | upper | escape_html", out) == 0);
    assert(out.result[..] == "&lt;A&gt;" && out.steps == 3);

    let rc_u = template_filters::apply_filter("hi", "trim | bogus", out);
    assert(rc_u == 2 && template_filters::filters_diagnostic(rc_u) == "unknown_filter" && out.steps == 0);
    print("E2E OK");
}
