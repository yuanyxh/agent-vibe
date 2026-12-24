# 基座生成协议

init 只负责把种子实例化为可开发的工程基座，不负责实现业务功能。

## 前置

- 画像已确认。
- 目标项目路径已确定，且与种子仓库分离。
- 领域最低必问项已覆盖。

## 产物清单

目标项目内必须实际存在且非空：

| 产物 | 判据 |
| --- | --- |
| `.agent/profile.yaml` | 必填字段完整，含 `seed_version` |
| `.agent/status.md`、`decisions.md`、`lessons.md`、`backlog.md`、`upgrades.md` | 有初始内容 |
| `.agent/rule-constraints.md` | 程序化约束与纯文本例外登记模板；表格可先使用占位行 |
| `.agent/plans/_template.md` | 计划模板存在；任务计划按需从模板创建 |
| `.agent/memory/README.md`、`INDEX.md` | 存在，索引可检索 |
| `.agent/environment.md` | 有探测记录 |
| `.agent/research.md` | 有版本基线、实践清单、agent 资产盘点、来源与采纳/拒绝理由 |
| `.agent/upstream-sources.md` | 登记官方来源、检查频率与上次核对日期 |
| `.agent/domains/<name>.md` | 每个 domain 一份 |
| `.agent/knowledge/README.md` | 有主题与触发条件 |
| 规则文件 | 权威正文在 `.agent/rules/`；`path` 范围入口为指向权威文件的薄平台入口；核心按 `protocols/zh/loading.md` 内联 |
| 技能文件 | 至少一个权威技能位于 `.agent/skills/<name>/SKILL.md`；每个配置平台有指向它的薄入口；头部只有平台字段 |
| 启动契约 | 含常驻约束、加载策略、技能索引、工作循环、验证命令；多平台项目以 `AGENTS.md` 为共享基线，平台契约文件为薄入口 |
| 工程化配置 | 格式化、静态检查、类型检查、忽略规则 |
| 本地钩子 | `pre-commit` 与 `commit-msg` 可执行，`core.hooksPath` 已设置，命令与 `verify.format` / `verify.lint` 一致 |
| PR 模板 | `repo_host=github` 时存在 `.github/PULL_REQUEST_TEMPLATE.md` |
| 项目骨架 | 可构建的最小结构，不含业务功能 |

## 顺序

1. 创建目标目录。
2. 写入状态、待办、依赖升级、规则约束、上游来源、画像（含 `seed_version`）与记忆索引骨架。
3. 执行环境探测。
4. 按 `protocols/zh/research.md` 写入最佳实践与 agent 资产盘点结论，并把官方来源登记到 `.agent/upstream-sources.md`。
5. 生成项目骨架与工程化配置。
6. 生长能力与领域定义。
7. 按 `protocols/zh/loading.md` 生成加载清单：每项内容的层、触发与机制。
8. 先在 `.agent/` 实例化规则与技能的权威副本，再为每个配置平台生成薄入口，逐文件写入，禁止只建目录。
9. 生成启动契约，只内联常驻内容与索引；多平台或包含 `generic` 时，共享基线写入 `AGENTS.md`，平台契约入口只做薄指针。
10. 校验全部非空、可执行且未超预算。
11. 输出基座清单，等待用户确认。
12. 用户确认后结束 init。

## 校验

- 用目录清单确认每个产物存在且非空。
- 运行 `scripts/verify-instantiation.sh <目标路径>`，错误项清零。
- 检查研究：`.agent/research.md` 存在，外部事实有来源、版本与日期，采纳项有映射；查询日期在 `agent.research_review_days` 内；`.agent/upstream-sources.md` 各行未过期。
- 运行工程化命令：格式化检查、静态检查、构建。
- 检查技能头部只含平台识别字段，规则无种子元数据。
- 检查共享权威：`.agent/skills` 权威技能存在；每个平台入口指向存在的权威文件；各平台目录无重复规则或技能正文。
- 检查加载：常驻 ≤ 200 行，核心内联 ≤ 60 行，除核心外无无范围规则。
- 检查每个 on-demand 项都有实际机制；无原生机制时标记降级。
- 规则登记：`.agent/rule-constraints.md` 存在；每条已确立的初始规则映射到约束或有效的纯文本例外。
- 检查启动读取集合只含契约与状态文件。
- 任一失败先修复，不得进入结束确认。

## 结束

确认后明确输出：

```text
基座已就绪：<目标路径>
后续开发请在该目录执行 build。
```

init 到此结束。禁止在 init 内继续实现业务功能或游戏逻辑。

## 禁止

- 只创建空目录而不写内容。
- 在种子仓库内直接开发业务项目。
- 把基座生成与业务开发混在一次执行中。
- 未确认基座就继续写功能代码。
