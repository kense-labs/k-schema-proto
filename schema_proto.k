namespace schema_proto;

import std;

struct Field { name: u8[..63] = "", kind: u8[..63] = "", number: i64 = 0, optional: bool = false }
struct Message { name: u8[..63] = "", fields: Field[64] = [Field { .. }; 64], n: i64 = 0 }
fn read_proto(text: const u8[:], out: Message&) -> bool {
    let s = trim(text); if !starts_with(s, "message ") || !ends_with(s, "}") { return false; }
    let a, body, ok = split_once(s[8..s.len - 1], '{'); if !ok || trim(a).len == 0 || trim(a).len > 63 { return false; }
    var m = Message { .. }; m.name = trim(a);
    if trim(body).len > 0 && !ends_with(trim(body), ";") { return false; }
    for item in split(body, ';') { var line = trim(item); if line.len == 0 { continue; }
        let opt = starts_with(line, "optional "); if opt { line = trim(line[9..]); }
        let kind, rest, found = split_once(line, ' '); let name, id, has = split_once(rest, '='); let n, number = parse_int(trim(id));
        if !found || !has || !number || n < 1 || n > 536870911 || (n >= 19000 && n <= 19999) || kind.len > 63 || trim(name).len == 0 || trim(name).len > 63 || m.n >= 64 { return false; }
        for j in m.n { if m.fields[j].number == n || m.fields[j].name[..] == trim(name) { return false; } }
        m.fields[m.n] = Field { trim(name), kind, n, opt }; m.n += 1; }
    out = m; return true;
}
