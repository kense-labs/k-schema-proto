import std;
import schema_proto from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    let nums = [0, 1, 2, 18999, 19000, 19999, 20000, 536870911, 536870912];
    for i in 9 { var m = schema_proto::Message { .. }; let text = str("message X { string x=1; int32 y=", nums[i], "; }"); let ok = schema_proto::read_proto(text, m);
        law(i, i == 2 || i == 3 || i == 6 || i == 7, ok, if ok { m.n == 2 && m.fields[1].number == nums[i] } else { m.n == 0 }); }
}
