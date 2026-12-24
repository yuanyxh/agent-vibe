---
id: seed/doc/rule-constraints
kind: doc
summary: 程序化规则约束与纯文本例外登记
applies_when: { project.type: any }
requires: []
grow: on-init
emits: state/constraints
verify: 每条规则都有可运行的约束条目或有效的纯文本例外
---

# 规则约束

## 程序化约束

| 规则 | 约束 | 质量门 | 最近验证 |
| --- | --- | --- | --- |
| <规则 ID 或 文件#规则> | verify.<key> / script:<path> / hook:<path> / ci:<path> | verify:<key> / hook:<path> / ci:<path> | YYYY-MM-DD |

## 纯文本例外

| 规则 | 理由 | 负责人 | 复核日期 | 待办 |
| --- | --- | --- | --- | --- |
| <规则 ID 或 文件#规则> | <为什么没有可执行约束> | <负责人> | YYYY-MM-DD | <待办编号> |

## 规则

- 每条已确立的规则或约定都必须出现在两张表之一，不得只停留在文本描述中。
- `规则` 使用稳定的规则编号或 `<规则文件>#<规则标题>`。
- `约束` 取 `verify.<key>`（画像命令）、`script:<path>`（可执行检查）、`hook:<path>`（钩子文件）或 `ci:<path>`（流水线文件）。
- `质量门` 取 `verify:<key>`、`hook:<path>` 或 `ci:<path>`，且必须实际运行所登记的约束。
- `最近验证` 记录该约束最近一次运行并按预期失败的日期。
- 纯文本例外记录为什么没有可执行约束、负责人、未来的 `复核日期`，以及 `.agent/backlog.md` 中跟踪转为程序化约束的未关闭待办。
- 新增约束后把规则从例外表移到约束表；`复核日期` 过期时重新转换或写入新的带日期记录。
