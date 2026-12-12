import std;
import http_etag from "..";
fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    let tags = ["", "\"a\"", "W/\"a\"", "\"b\"", "W/\"b\"", "\"\""];
    let tests = ["*", "\"a\"", "W/\"a\"", "\"b\"", "W/\"b\"", "\"\"", "\"b\", W/\"a\"", "\"a\", bad", "\"a\"\r\n", ""];
    let strong = [62, 2, 0, 8, 0, 32, 8]; let weak = [62, 6, 6, 24, 24, 32, 30];
    var n = 0; for i in 6 { for j in 10 { for strength in 2 { for initial in 2 {
        var result = initial == 1; let rc = http_etag::matches_etag(tags[i], tests[j], strength == 1, result);
        var expected = initial == 1; if j < 7 { let mask = if strength == 1 { strong[j] } else { weak[j] }; expected = (mask & (1 << i)) != 0; }
        law(n, j < 7, rc == 0, result == expected); n += 1;
    } } } }
}
