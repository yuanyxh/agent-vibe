# 变更记录

种子仓库以 `SEEDS_VERSION` 为对外版本，使用语义版本。生成项目在 `.agent/profile.yaml` 记录 `seed_version`，升级按 `protocols/zh/upgrade-seeds.md` 执行。

## 1.13.0 - 2027-01-01

- 要求干净审查视角：审查只使用变更本身、权威规则与可执行检查；禁止把特定背景、既往发现、实现叙述、委派者假设或记忆中的结论带入审查上下文。
- 隔离多轮审查：每轮在全新上下文中启动，轮次间不共享审查数据、发现、笔记或上一轮提示词；全部轮次封存后再汇总结果。
- 协作规则新增 `COL-10`（版本 3）并接入 `review`；调整上报下界的新颖条件与收敛判据，使任一轮都不依赖另一轮的数据。
- 两个 README 的版本徽章与 `SEEDS_VERSION` 同步。

## 1.12.0 - 2026-12-24

- 新增 `protocols/{en,zh}/methodology-refresh.md`，定义对种子规则、能力、知识包与项目研究结论所依赖外部标准的周期性复核。
- 新增 `UPSTREAM_SOURCES.md` 与 `UPSTREAM_SOURCES.zh.md` 作为种子仓库来源登记表，并新增 `seeds/{en,zh}/docs/upstream-sources.md` 文档种子供生成项目使用。
- 画像新增 `agent.research_review_days`（默认 90 天），并把来源登记与研究时效接入 `init`、`bootstrap`、`loading`、`maintenance`、`steward`、`evolve`、`verify`、`upgrade-seeds`、`capabilities/best-practices` 与 `capabilities/knowledge`。
- 扩展 `scripts/verify-seeds.sh`：要求知识包 `sources` 非空，`review_by` 或登记表条目进入 14 天窗口时告警，校验登记表行格式，并新增可选的 `--check-links` URL 可达性检查。
- 扩展 `scripts/verify-instantiation.sh`：按 `agent.research_review_days` 校验 `.agent/research.md` 查询日期，校验 `.agent/upstream-sources.md` 的检查频率与上次核对日期；新增研究过期与来源过期夹具。
- 修复 `AGENTS.zh.md` 与 `README.zh.md` 中重复的 `seeds/zh/` 条目。
- 两个 README 的版本徽章与 `SEEDS_VERSION` 同步。

## 1.11.0 - 2026-12-24

- 新增 `debuggability` 规则（`DBG-01` 至 `DBG-05`）：可复现入口、失败上下文、按环境的诊断开关、可回放证据与可维护的诊断残留。
- 新增 `traceability` 规则（`TRC-01` 至 `TRC-06`）：状态变更审计记录、端到端还原、变更链路、决策记录保留、证据留存与完整、追踪数据隐私。
- 升级 `observability` 规则至版本 2：适用于全部项目类型，覆盖后台与定时任务，新增结构化信号（`OBS-05`）与失败路径信号（`OBS-06`），告警与成本规则改为以实际存在为前提。
- 将 `observability`、`debuggability`、`traceability` 接入 `build`、`review`、`hunt`、`operate`、`ship` 的规则读取；审查优先级清单新增可观测性、可调试性与可追溯性检查。
- 收紧规则边界：`OBS-01` 负责关联标识的生成与传播，`DBG-02` 保留错误上下文并引用该标识，`TRC-02` 负责还原；明确 `OBS-04`/`TRC-06` 与 `OBS-06`/`DBG-02` 的边界；补充对 `TST-02`、`TST-07`、`VCS-06`、`VCS-02`、`DPL-04`、`DOC-04`、`DEC-01` 与 `DEC-03` 的交叉引用；三项关注点规则统一为 `grow: on-init` 与 `requires: []`。
- 更新 `knowledge/observability.md`、`debugging-playbook.md` 与 `interaction-observability.md` 与新规则对齐；新增 `knowledge/traceability.md` 并登记到知识索引。
- 新增 `security-audit` 规则（`AUD-01` 至 `AUD-08`）：按 `quality.security_level` 扩展审计范围、拒绝与成功事件记录、独立防篡改存储、定期权限复核、可执行安全检查、高风险变更安全审查、密钥生命周期审计与审计失败可见。
- 新增 `knowledge/security-audit.md` 并登记到知识索引；将 `security-audit.md` 接入 `build`、`review`、`ship`、`operate`；审查优先级清单新增安全审计，发布前置检查新增高风险变更审查。
- 新增 `.agent/rule-constraints.md` 文档种子，作为程序化规则约束与纯文本例外的结构化登记；`ENG-09` 升级至版本 4，同步更新 `evolve`、`verify`、`bootstrap`、`loading` 与 `init`/`build`/`learn`/`review`/`steward` 的维护与校验要求。
- 扩展 `scripts/verify-instantiation.sh`：校验约束存在性与质量门接线、纯文本例外字段、未来复核日期、未关闭待办链接与两表重叠，并加入 golden 与负例夹具；扩展 `scripts/verify-seeds.sh` 校验登记模板与 `verify` 中的可执行脚本入口。
- 两个 README 的版本徽章与 `SEEDS_VERSION` 同步。

## 1.10.0 - 2026-12-23

- 新增 `ENG-09`：项目开发过程中确立的规则与约定必须绑定程序化限制（lint 规则、类型约束、断言、钩子或 CI 命令）并接入质量门；纯文本规则须记录理由、责任人、`review_by` 与待办项。
- 要求 `learn`、`build`、`review`、`steward` 与提炼协议把新规则绑定为程序化约束，或登记纯文本例外。
- 演进协议复核时核实规则的程序化约束仍存在并在质量门中运行；明确 `verify` 为可执行入口或纯文本理由。
- `verify-seeds` 拒绝 `verify` 为空的规则种子。
- 两个 README 的版本徽章与 `SEEDS_VERSION` 同步。

## 1.9.0 - 2026-12-22

- 强化 `ENG-03` 为强制强类型检查：语言或生态支持静态类型时启用严格检查并纳入质量门；非必要情况禁止非强类型定义，确需使用时必须写明理由。
- 新增 `ENG-08`：所有检查、校验与缺陷检测必须程序化，提供可执行命令或脚本并接入本地钩子与 CI；人工检查只能补充。
- 两个 README 的版本徽章与 `SEEDS_VERSION` 同步。

## 1.8.0 - 2026-12-21

- 新增多平台画像字段 `agent.platforms`（旧单值 `agent.platform` 按单元素列表读取）；多人或混合 Agent 团队推荐包含 `generic`。
- 确立 `.agent/` 为共享权威：技能权威正文位于 `.agent/skills/<name>/SKILL.md`；路径规则权威正文位于 `.agent/rules/<name>.md`；平台技能与路径入口为薄指针，不得复制正文。
- 配置多个平台或包含 `generic` 时，以 `AGENTS.md` 为共享契约基线，平台契约文件只做薄入口。
- 新增 `COL-09` 共享 agent 基线；在种子升级与 loading/grow/bootstrap/verify 协议中补充 1.8.0 迁移步骤；同步四个平台的适配器说明。
- 扩展 `verify-instantiation` 的共享权威指针校验，并新增回归夹具。

## 1.7.3 - 2026-12-21

- 新增 `protocolization` 规则（`PRO-01` 至 `PRO-06`）：按共享状态、多机制或可重复验证的真实需求协议化；要求单一权威源、显式状态、声明式降级、协议生命周期元数据与开放扩展。
- 新增 `protocols/en/protocol.md` 及中文镜像，作为协议模板，规定元数据与必备章节。
- 将 `protocolization` 接入 `build` 与 `review` 的规则读取。
- 两个 README 的版本徽章与 `SEEDS_VERSION` 同步。

## 1.7.2 - 2026-12-21

- 新增 `generalization` 规则（`GEN-01` 至 `GEN-09`）：禁止过拟合，要求样本不固化、具体值外置、开放建模、阈值有据与可续截断、环境中立、测试不拟合、提示词只写原则、文档只写通用约束、例外可见且可检查。
- 将 `generalization` 接入 `build` 与 `review` 的规则读取。
- 两个 README 的版本徽章与 `SEEDS_VERSION` 同步。

## 1.7.1 - 2026-12-16

- 将 `DOC-15`、`DOC-16` 拆入新规则 `documentation-audience`，使每条规则正文保持 120 行预算内；`learn` 同时读取两个文档规则。
- 1.7.0 合并后的 `documentation` 规则正文在新增两条后超出 120 行预算。

## 1.7.0 - 2026-12-11

- 新增 `DOC-15`：人类文档与 Agent 文档各自只声明一类受众；人类文档说明用途与原因，Agent 文档承载加载索引、约束与工作循环。
- 新增 `DOC-16`：命令、路径、接口与配置只在一处权威文档完整出现；另一受众的文档引用而不复制。
- 扩展 `capability/documentation`：加入 Agent 读者、Agent 契约产物与单一权威源验证。
- 两个 README 的版本徽章与 `SEEDS_VERSION` 同步。

## 1.6.1 - 2026-11-25

- 新增 `UIX-06`：中文文案与英文、英文标点、数字之间保留一个半角空格，全角中文标点两侧不加空格。
- 扩充 `DOC-13`，补充英文标点空格要求与直接相连的反例。
- 新增 `SEC-05`（外部工具声明允许的操作，而不是默认全量访问）与 `SEC-06`（扫描构建产物与配置中的机器凭据，随后恢复）。
- 两个 README 的版本徽章与 `SEEDS_VERSION` 同步。

## 1.6.0 - 2026-11-23

- 新增 `capability/interaction-loop`：每个交互面都具备开发期回路，从启动、驱动、观测到断言，并按切片留证据。
- 新增 `interaction-observability` 知识包，覆盖视觉、终端与协议交互的证据方法。
- 新增 `TST-10` 并接入 `build`、`hunt`、`review` 与 `init`；环境记录必须含反馈回路段并实际运行一次。
- 环境协议增加回路可执行校验；`upgrade` 对低于 1.6.0 的项目提示缺失回路段，不改写用户文件。
- 实例化校验与夹具增加反馈回路段；`seed_version` 为 1.6.0 及以上缺失即失败。
- 两个 README 的版本徽章与 `SEEDS_VERSION` 同步。

## 1.5.1 - 2026-11-20

- 新增 `UIX-05`：表单字段声明正常、禁用与只读三种状态；可编辑字段提供清除操作；禁用与只读字段不可清除或修改。
- 明确 `UIX-01` 为数据类组件的正常、加载、空与异常状态。
- 两个 README 的版本徽章与 `SEEDS_VERSION` 同步。

## 1.5.0 - 2026-11-07

- 新增 `capability/agent-environment` 与 `steward`：周期性检查提示词、规则、技能、记忆、钩子、MCP、子代理、命令、插件与环境；腐化发现带证据与可回滚动作。
- 新增 `capability/isolated-environment` 与 `sandbox`：选择容器、进程、虚拟机或阻塞；创建使用合成数据、默认拒绝外联并可验证拆除的端到端环境。
- 新增 `protocols/{en,zh}/maintenance.md` 与 MNT-01 至 MNT-04：变更后捕获、周期性 agent 体检、E2E 前隔离、用户修正优先。
- `learn` 增加架构、反模式与死代码检测；新增 `code-health` 与 `agent-maintenance` 知识包。
- 画像新增维护与隔离字段；`init` 创建体检基线并记录隔离决策；适配器映射钩子、自动化与调度，并显式标注降级。

## 1.4.0 - 2026-11-02

- 新增依赖检查：锁定文件存在、安装可复现、漏洞与许可证审计、升级扫描。
- 画像、启动契约与验证命令新增 `stack.lockfile`、`verify.outdated`、`verify.audit`。
- 新增 `.agent/upgrades.md`，记录版本候选项、推荐与升级决策。
- `upgrade` 增加检测、推荐、确认与升级后重扫；供应链能力与实例化校验同步扩展。

## 1.3.0 - 2026-11-02

- 新增计划能力、计划协议，以及任务计划与待办文档种子。
- 新增 `CTX-04` 至 `CTX-06`：多步骤计划必须写入 `.agent/plans/`，逐步对账并附证据；未排期工作必须进入唯一的 `.agent/backlog.md`。
- 把计划机制接入 `init`、`build`、`operate`、启动契约、加载策略、基座生成与校验。
- 新增偏移记录，要求写明原因与影响，使计划变更可见而非静默发生。
- 从 1.2 升级的生成项目需补充 `.agent/backlog.md` 与 `.agent/plans/_template.md`；初始化已默认创建两者。

## 1.2.0 - 2026-11-02

- 新增 `VCS-07` 任务分支隔离：确认工作区干净，从最新主干创建 `<type>/<task-slug>` 分支，禁止在主干直接开发，并明确处理既有未提交改动。
- 画像、启动契约与实例化流程新增 `delivery.trunk_branch`。
- `build` 与 `review` 增加分支预检，并检查分支基点与工作区卫生。

## 1.1.0 - 2026-11-01

- 文档改为 `seeds/`、`protocols/`、`adapters/`、`examples/`、`packs/` 下的 `en/` 与 `zh/` 双目录结构。
- 英文成为权威文档语言，并补齐完整中文镜像。
- 新增 `LICENSE`（MIT）、`CONTRIBUTING.md`、`SECURITY.md`、`CODE_OF_CONDUCT.md`、Issue 模板与扩展后的 `.gitignore`。
- `scripts/verify-seeds.sh` 扩展为同时校验两侧语言树、平台矩阵、适配器与跨文档链接。
- 脚本用户可见输出改为英文。
- 新增中英双语 README、CAPABILITIES、AGENTS 与 CHANGELOG。

## 1.0.0 - 2026-10-29

- 首次版本化：新增 `SEEDS_VERSION`、本记录与 `protocols/upgrade-seeds.md`。
- 新增 Codex 适配器；`generic` 只覆盖通用平台。
- 新增 5 个高频领域参考定义：web-app、backend、cli、web-marketing、desktop。
- 记忆协议新增条目编号、容量归档与外部条目引用。
- 新增实例化校验脚本与 golden fixture；种子自检扩展语义检查。
- 新增 CI，推送与合并请求都执行种子校验。
