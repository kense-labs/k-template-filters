namespace template_filters_core;

import std;

inline fn _k_at(b: const u8[:], i: i64) -> u8 {
    return if i >= 0 && i < b.len { b[i] } else { 0 };
}
inline fn run_one(src: const u8[:], name: const u8[:], dst: u8[>..]&) -> bool {
    dst.clear();
    if name == "trim" {
        dst.append(trim(src));
        return true;
    }
    if name == "upper" {
        for i in src.len {
            let b = src[i];
            dst.push(if b >= 97 && b <= 122 { (b - 32) } else { b });
        }
        return true;
    }
    if name == "lower" {
        for i in src.len {
            let b = src[i];
            dst.push(if b >= 65 && b <= 90 { (b + 32) } else { b });
        }
        return true;
    }
    if name == "reverse" {
        for i in src.len {
            dst.push(_k_at(src[..], src.len - 1 - i));
        }
        return true;
    }
    if name == "escape_html" {
        for i in src.len {
            let b = src[i];
            if b == 60 { dst.append("&lt;"); }
            else if b == 62 { dst.append("&gt;"); }
            else { dst.push(b); }
        }
        return true;
    }
    return false;
}
