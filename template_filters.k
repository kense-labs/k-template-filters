namespace template_filters;

import std;
import .internal.template_filters_core;

struct FilterOut {
    result: u8[..255] = "",
    steps:  i64       = 0,
}

fn filters_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_pipeline"; }
    if rc == 2 { return "unknown_filter"; }
    return "output_overflow";
}

fn apply_filter(input: const u8[:], pipeline: const u8[:], out: FilterOut&) -> i64 {
    out = FilterOut { .. };
    if trim(pipeline).len == 0 {
        return 1;
    }
    var cur = str(input);
    var next_buf: u8[>..] = [];
    var steps:    i64     = 0;

    for seg in split(pipeline, '|') {
        let name = trim(seg);
        if name.len == 0 {
            return 2;
        }
        let ok_step = template_filters_core::run_one(cur[..], name, next_buf);
        if !ok_step {
            return 2;
        }
        if next_buf.len > 255 {
            return 3;
        }
        cur = str(next_buf[..]);
        steps += 1;
    }
    out = FilterOut { result: cur[..], steps: steps };
    return 0;
}
