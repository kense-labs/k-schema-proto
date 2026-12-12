# k-schema-proto

K 语言的协议定义解析库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

单条 message、普通和 optional 字段、字段编号与名称去重。最多 64 字段，不解析 import、嵌套定义和注释。

## 使用

```k
import schema_proto from "kense-labs/k-schema-proto@main";
```

[实际接口](schema_proto.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为编号零、保留区间、最大值、越界和重复字段。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
