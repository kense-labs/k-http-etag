import std;
import http_etag from "..";
fn main() {
    let tag = http_etag::strong_tag("abc"); assert(tag[..] == "\"ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad\"");
    var hit = false;
    assert(http_etag::matches_etag("\"a,b\"", " W/\"a,b\", \"x\"", false, hit) == 0 && hit);
    assert(http_etag::matches_etag("\"a,b\"", "\"a,b\", W/\"", true, hit) == 2 && hit);
    assert(http_etag::precondition(tag, "*", str("W/", tag), true) == 304);
    assert(http_etag::precondition(tag, "\"old\"", tag, true) == 412 && http_etag::precondition("", "", "*", false) == 200);
    assert(!http_etag::allow_range(tag, str("W/", tag)) && !http_etag::allow_range(tag, "*") && http_etag::allow_range(tag, tag));
    assert(!http_etag::allow_range(tag, str(tag, ",", tag)));
    var long_body = str(""); for i in 120 { long_body.push(97); }
    assert(http_etag::strong_tag(long_body).len == 66);
    print("E2E OK");
}
