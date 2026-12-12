import std;
import schema_proto from "..";

fn main() {
    var m = schema_proto::Message { .. }; assert(schema_proto::read_proto("message A { optional string name = 1; B child = 2; }", m) && m.n == 2 && m.fields[0].optional);
    assert(!schema_proto::read_proto("message A {int32 a=1; int32 b=1;}", m) && m.n == 2);
    print("E2E OK");
}
