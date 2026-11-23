# 交互反馈回路种子实施计划

**目标：** 让 agent 在开发交互类产物时先具备可重复的「启动 → 驱动 → 观测 → 断言」回路，并把回路证据作为每个切片的交付条件。

**背景：** 现有种子只有收尾验证（TST-07/08/09、build 自测截图），开发和排障时仍靠读代码想象；markdown-wysiwyg 的 interaction-trace 只在单个项目沉淀，未抽象回种子。2026-11-23 用户确认按「完整能力、全部交互类」落地。

**架构：** 新增 `capability/interaction-loop` 定义回路保证，新增 `knowledge/interaction-observability` 提供各形态观测手段；`testing.md` 增加 TST-10 作为证据规则；`build`、`hunt`、`review`、`init` 与环境协议接入回路；实例化校验只对 `seed_version >= 1.6.0` 的项目强制。

**技术栈：** Markdown 种子文档与 Bash/Python 校验脚本；无运行时依赖。

**计划状态：** 已批准

**依据：** 记忆 `3196c870`、`3f37bcb2`、`015c8fac`、`ac34f52a`；用户 2026-11-23 的两项口径确认；`AGENTS.md` 的种子格式与双语约束。

## 非目标

- 不修改任何已生成项目；旧项目只由 `upgrade` 提示补齐（用户 2026-11-23 确认）。
- 不新增交互专用技能，回路由 `build`、`hunt`、`review` 执行（本次设计决定，批准时可改为新增技能）。
- 不修改 TST-07/08/09 的既有语义，TST-10 只补充开发期要求（本次设计决定）。
- 不在 `capability`、规则或技能正文中写具体平台实现；平台手段只进知识包（`AGENTS.md` 硬规则）。

## 全局约束

- `seeds/en/` 为权威，`seeds/zh/` 为镜像；文件、标题、列表数量与交叉引用必须对齐。
- `seeds/en/**` 禁止出现具体技术栈名、个人路径、平台路径（`scripts/verify-seeds.sh:64-70`）。
- 规则文件不超过 120 行；`check-format.sh` 要求无 CRLF、无行尾空格、无 Tab、文件以换行结尾。
- 新增知识包必须同时登记 `seeds/en/knowledge/INDEX.md` 与 `seeds/zh/knowledge/INDEX.md`（`verify-seeds.sh:215-223`）。
- 版本升到 `1.6.0`：新增能力、知识包与规则，按语义版本取 minor。
- 旧项目判定线：`seed_version < 1.6.0` 只提示；`>= 1.6.0` 缺失回路段才失败。
- 校验命令：`scripts/check-format.sh`、`scripts/verify-seeds.sh --strict`、`scripts/test-fixtures.sh`。

## 复杂度追踪

无。新增文件都是能力、知识、规则与校验，没有引入运行时结构或额外抽象层。

## 假设

- 「交互类」按用户确认覆盖图形界面、CLI/TUI 与协议级调试；无交互面的 library 在回路段写不适用及原因。
- 回路段标题英文为 `## Feedback loop`，中文为 `## 反馈回路`；校验同时接受两种写法。
- 旧项目升级由 `upgrade` 输出待补清单，不自动改写用户文件。

## 取舍

| 决策 | 代价 | 什么证据会让我改主意 |
| --- | --- | --- |
| TST-10 放 `testing.md`，不新增 UI 规则编号 | 界面路径规则不会直接触发该条；依赖 build/review 读取 testing.md | review/build 连续两轮未核对 TST-10，则改为 `ui.md` 的 UIX-06 并在 testing.md 保留索引 |
| 只对 `seed_version >= 1.6.0` 强制 | 存量项目可能长期缺失回路 | 旧项目在 upgrade 后仍反复出现「忽略交互」缺陷，则改为升级完成即强制 |
| 不新增独立技能 | `build` 步骤变长 | build 单次会话出现步骤遗漏两次，则拆出 `observe` 技能 |
| 回路证据默认放系统临时目录，长期样本才入库 | 证据不可追溯时需重跑 | 连续两次无法复盘历史证据，则改为项目内证据目录并加忽略规则 |

## 交付分档

| 阶段 | 范围 | 交付标准 |
| --- | --- | --- |
| MVP | T1、T2 | 能力与知识包可用，TST-10 与 build 接入完成，种子校验通过 |
| 完整版 | T1-T5 | 所有技能、协议、导航、版本与夹具同步，三条校验通过 |
| 增强 | 后续 | 独立 observe 技能、自动截图差异基线、证据归档命令 |

## 存储与迁移

| 场景 | 行为 |
| --- | --- |
| 首次运行（无数据文件） | 不涉及；种子仓库无运行时数据 |
| 有旧格式数据 | 不涉及 |
| 数据文件解码失败 | 不涉及 |
| 旧版本程序写回 | 不涉及 |
| 旧版本读到新数据 | 新文件与段落对旧项目不可见；旧项目只在 `upgrade` 时收到待补清单 |
| 旧项目升级 | `seed_version < 1.6.0` 时检测 `.agent/environment.md` 是否含回路段；缺失则输出待补内容与位置，不改写；用户确认后按 `init` 步骤补段并更新 `seed_version` |

## 性能与资源预算

| 项 | 上限 | 超限行为 | 验收基线 |
| --- | --- | --- | --- |
| 视觉界面回路一次走查 | 120 秒 | 判定回路不可用，按 TST-09 移交并记录原因 | 单命令启动并产出至少一份截图或录屏 |
| CLI/TUI 回路一次走查 | 30 秒 | 同上 | 单脚本驱动并产出终端转录 |
| 协议回路一次走查 | 30 秒 | 同上 | 单脚本请求并产出状态码与响应摘要 |
| 热重载等待 | 10 秒 | 改用重启命令并记录 | 改动后 10 秒内可观测 |
| 入库证据单文件 | 5 MB | 只保留索引与复现命令 | 超限样本不入库 |
| 每切片证据 | 至少 1 份 | 无证据不得标记切片完成 | 计划或交付摘要可定位证据 |

## 文件结构

| 文件 | 动作 | 职责 |
| --- | --- | --- |
| `seeds/en/capabilities/interaction-loop.md` | 新建 | 定义交互反馈回路的保证、问题、产物与验证 |
| `seeds/zh/capabilities/interaction-loop.md` | 新建 | 中文镜像 |
| `seeds/en/knowledge/interaction-observability.md` | 新建 | 各交互形态的驱动、观测、证据与判据 |
| `seeds/zh/knowledge/interaction-observability.md` | 新建 | 中文镜像 |
| `seeds/en/rules/by-concern/testing.md` | 修改 | 新增 TST-10，扩展触发条件，版本升 4 |
| `seeds/zh/rules/by-concern/testing.md` | 修改 | 中文镜像 |
| `seeds/en/skills/build/SKILL.md` | 修改 | 开工确认回路、每切片走回路、完成条件 |
| `seeds/zh/skills/build/SKILL.md` | 修改 | 中文镜像 |
| `seeds/en/skills/hunt/SKILL.md` | 修改 | 第 0 步扩展为交互缺陷确认驱动与观测 |
| `seeds/zh/skills/hunt/SKILL.md` | 修改 | 中文镜像 |
| `seeds/en/skills/review/SKILL.md` | 修改 | 交互改动核对 TST-10 证据 |
| `seeds/zh/skills/review/SKILL.md` | 修改 | 中文镜像 |
| `seeds/en/skills/init/SKILL.md` | 修改 | 完成条件与步骤 3 增加回路声明与实际跑通 |
| `seeds/zh/skills/init/SKILL.md` | 修改 | 中文镜像 |
| `seeds/en/capabilities/dev-environment.md` | 修改 | 边界指向 interaction-loop |
| `seeds/zh/capabilities/dev-environment.md` | 修改 | 中文镜像 |
| `protocols/en/environment.md` | 修改 | 探测步骤 6 增加回路可执行校验 |
| `protocols/zh/environment.md` | 修改 | 中文镜像 |
| `protocols/en/upgrade-seeds.md` | 修改 | 新增旧项目回路段待补提示 |
| `protocols/zh/upgrade-seeds.md` | 修改 | 中文镜像 |
| `seeds/en/knowledge/INDEX.md` | 修改 | 登记新知识包 |
| `seeds/zh/knowledge/INDEX.md` | 修改 | 中文镜像 |
| `CAPABILITIES.md`、`CAPABILITIES.zh.md` | 修改 | 能力导航新增回路行 |
| `README.md`、`README.zh.md` | 修改 | 版本徽章与 init 产物树增加环境记录 |
| `AGENTS.md`、`AGENTS.zh.md` | 修改 | capability 职责增加回路定义边界 |
| `SEEDS_VERSION` | 修改 | 1.6.0 |
| `CHANGELOG.md`、`CHANGELOG.zh.md` | 修改 | 1.6.0 条目 |
| `scripts/verify-instantiation.sh` | 修改 | 新增 `check_interaction_loop(profile)` |
| `tests/fixtures/golden/.agent/profile.yaml` | 修改 | `seed_version` 升 1.6.0，补 `ui.has_ui` |
| `tests/fixtures/golden/.agent/environment.md` | 修改 | 补 Feedback loop 段 |
| `scripts/test-fixtures.sh` | 修改 | 新增缺失回路段必须失败的负例 |

## 依赖图

```mermaid
flowchart TD
    T1[能力与知识包] --> T2[规则与开发技能]
    T2 --> T3[初始化与协议]
    T3 --> T4[校验与夹具]
    T4 --> T5[版本与导航]
```

## 任务索引

| 编号 | 标题 | 依赖 | 规模 |
| --- | --- | --- | --- |
| T1 | 新增能力与知识包 | 无 | M |
| T2 | 新增 TST-10 并接入 build/hunt/review | T1 | M |
| T3 | 接入 init、环境协议与升级提示 | T2 | M |
| T4 | 扩展实例化校验与夹具负例 | T3 | M |
| T5 | 版本、导航与变更记录 | T4 | S |

详细验收、验证命令与步骤见同目录 `tasks.md`。

## 检查点

### 检查点 A（T1-T3 后）

- [x] `scripts/verify-seeds.sh --strict` 0 错误 0 警告
- [x] en/zh 新增文件成对，知识包索引已登记
- [x] TST-10 在 build 与 review 技能中被引用

### 检查点 B（T4-T5 后）

- [x] `scripts/check-format.sh` 通过
- [x] `scripts/verify-seeds.sh --strict` 通过
- [x] `scripts/test-fixtures.sh` 通过，包含回路段缺失负例
- [x] `SEEDS_VERSION`、两个 CHANGELOG、两个 README 徽章一致

## 未覆盖输入类

| 输入或条件 | 期望行为 | 对应测试任务 |
| --- | --- | --- |
| 项目无交互面（library） | 回路段写不适用及原因；校验只查段存在 | T4 负例仅覆盖缺失段 |
| 回路无法自动化 | 按 TST-09 输出人工移交清单，并在环境记录写降级原因 | T3 协议与 T4 校验 |
| 旧项目 `seed_version < 1.6.0` | 校验只 warn；upgrade 输出待补清单 | T4 版本分支、T3 升级协议 |
| 证据超过 5 MB | 只保留索引与复现命令，不入库 | T1 能力正文与 T3 协议 |
| 证据目录被误提交 | 检查点 B 的 diff 复核与忽略规则 | T5 检查 |

## 风险与回滚

| 风险 | 影响 | 缓解 | 回滚 |
| --- | --- | --- | --- |
| 回路要求被走形式 | 中 | 单命令、可重复、每切片至少一份证据；review 核对 | 删除 TST-10 并还原 build/review 相关段落：`git checkout -- seeds/en/rules/by-concern/testing.md seeds/zh/rules/by-concern/testing.md seeds/en/skills/build/SKILL.md seeds/zh/skills/build/SKILL.md` |
| 旧项目被新校验阻塞 | 高 | 只对 `seed_version >= 1.6.0` 失败，旧版 warn | 将 `.agent/profile.yaml` 的 `seed_version` 写回 1.5.1，保留升级记录 |
| 夹具更新掩盖回归 | 中 | 新增「删除回路段必须失败」负例 | `git checkout -- tests/fixtures/golden scripts/test-fixtures.sh` |
| 双语镜像漂移 | 中 | 检查点 A/B 对比文件数量与标题 | 按 `seeds/en` 对应文件重写 `seeds/zh` 镜像 |
| 规则编号冲突 | 低 | `verify-seeds.sh` 自动查重 | 修改编号后重跑 `scripts/verify-seeds.sh --strict` |

## 开放问题

- 无。旧项目处理与交互边界已由用户 2026-11-23 确认；其余为设计决定并已写入取舍表。

## 批准记录

- 状态：已批准
- 批准人：用户（对话确认）
- 批准时间：2026-11-23
