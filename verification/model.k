import std;
import template_filters from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for f1 in 4 {
        for f2 in 3 {
            for has_second in 2 {
                let n1 = if f1 == 0 { "trim" } else if f1 == 1 { "upper" } else if f1 == 2 { "lower" } else { "bad1" };
                let n2 = if f2 == 0 { "reverse" } else if f2 == 1 { "escape_html" } else { "bad2" };
                var pipe = str(n1);
                if has_second == 1 {
                    pipe.append(" | ");
                    pipe.append(n2);
                }
                let expected = f1 < 3 && (has_second == 0 || f2 < 2);
                var out = template_filters::FilterOut { .. };
                let rc = template_filters::apply_filter(" aB ", pipe[..], out);
                let actual = rc == 0;
                let post = if expected {
                    out.steps == 1 + has_second && out.result.len > 0
                } else {
                    out.steps == 0 && rc != 0
                };
                law(idx, expected, actual, post);
                idx += 1;
            }
        }
    }
}
