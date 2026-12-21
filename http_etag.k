namespace http_etag;
import std;
import .internal.etag_hash;
inline fn etag_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; } if rc == 1 { return "invalid current validator"; } return "invalid condition";
}
inline fn strong_tag(bytes: const u8[:]) -> u8[>..] {
    let digest = etag_hash::sha256_hex(bytes); return str("\"", digest, "\"");
}
fn ows(s: const u8[:], i: i64&) { while i < s.len && (s[i] == 32 || s[i] == 9) { i += 1; } }
fn scan(s: const u8[:], i: i64&, start: i64&, weak: bool&) -> bool {
    weak = starts_with(s[i..], "W/"); if weak { i += 2; }
    if i >= s.len || s[i] != 34 { return false; }
    i += 1; start = i;
    while i < s.len && s[i] != 34 { if s[i] < 33 || s[i] == 127 { return false; } i += 1; }
    if i >= s.len { return false; } i += 1; return true;
}
// Empty current means there is no selected representation. A quoted empty tag is valid.
fn matches_etag(current: const u8[:], condition: const u8[:], strong: bool, out: bool&) -> i64 {
    var p = 0; var start = 0; var weak = false;
    if current.len > 8192 || (current.len != 0 && (!scan(current, p, start, weak) || p != current.len)) { return 1; }
    if condition.len > 8192 { return 2; }
    var i = 0; ows(condition, i);
    if i < condition.len && condition[i] == 42 {
        i += 1; ows(condition, i); if i != condition.len { return 2; } out = current.len != 0; return 0;
    }
    var hit = false; var count = 0;
    loop {
        var first = 0; var soft = false;
        if !scan(condition, i, first, soft) { return 2; }
        count += 1; if count > 128 { return 2; }
        if current.len != 0 && (!strong || (!weak && !soft)) && current[start..p - 1] == condition[first..i - 1] { hit = true; }
        ows(condition, i); if i == condition.len { break; } if condition[i] != 44 { return 2; } i += 1; ows(condition, i);
    }
    out = hit; return 0;
}
inline fn precondition(current: const u8[:], if_match: const u8[:], if_none: const u8[:], read: bool) -> i64 {
    var hit = false;
    if if_match.len > 0 { if matches_etag(current, if_match, true, hit) != 0 { return 400; } if !hit { return 412; } }
    if if_none.len > 0 { if matches_etag(current, if_none, false, hit) != 0 { return 400; } if hit { return if read { 304 } else { 412 }; } }
    return 200;
}
inline fn allow_range(current: const u8[:], validator: const u8[:]) -> bool {
    if validator.len == 0 { return true; }
    var i = 0; var start = 0; var weak = false; ows(validator, i);
    if !scan(validator, i, start, weak) || weak { return false; } ows(validator, i); if i != validator.len { return false; }
    var hit = false; return matches_etag(current, validator, true, hit) == 0 && hit;
}
