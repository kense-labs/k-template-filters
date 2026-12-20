import std;
import template_filters from "..";

fn main() {
    var out = template_filters::FilterOut { .. };
    assert(template_filters::apply_filter("  <a> ", "trim | upper | escape_html", out) == 0);
    assert(out.result[..] == "&lt;A&gt;" && out.steps == 3);

    let rc_u = template_filters::apply_filter("hi", "trim | bogus", out);
    assert(rc_u == 2 && template_filters::filters_diagnostic(rc_u) == "unknown_filter" && out.steps == 0);

    // Empty pipeline, empty segment, lower + reverse, output overflow & diagnostic
    assert(template_filters::apply_filter("hi", "  ", out) == 1);
    assert(template_filters::apply_filter("hi", "trim | ", out) == 2);
    assert(template_filters::apply_filter("AbC", "lower | reverse", out) == 0 && out.result[..] == "cba");
    var lt100: u8[>..] = [];
    for i in 100 { lt100.push(60); }
    let rc_o = template_filters::apply_filter(lt100[..], "escape_html", out);
    assert(rc_o == 3 && template_filters::filters_diagnostic(rc_o) == "output_overflow");
    print("E2E OK");
}
