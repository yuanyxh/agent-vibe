# 交互反馈回路任务清单

- [x] T1 新增能力与知识包（依赖：无，规模：M）
- [x] T2 新增 TST-10 并接入 build/hunt/review（依赖：T1，规模：M）
- [x] T3 接入 init、环境协议与升级提示（依赖：T2，规模：M）
- [x] T4 扩展实例化校验与夹具负例（依赖：T3，规模：M）
- [x] T5 版本、导航与变更记录（依赖：T4，规模：S）

## 检查点 A（T1-T3）

- [x] `scripts/verify-seeds.sh --strict` 通过
- [x] en/zh 新增文件成对，两个知识索引已登记
- [x] TST-10 在 build 与 review 技能中被引用

## 检查点 B（T4-T5）

- [x] `scripts/check-format.sh` 通过
- [x] `scripts/verify-seeds.sh --strict` 通过
- [x] `scripts/test-fixtures.sh` 通过，包含缺失回路段负例
- [x] 版本号、两个 CHANGELOG、两个 README 徽章一致

---

## T1 新增能力与知识包

**文件**

- 新建：`seeds/en/capabilities/interaction-loop.md`
- 新建：`seeds/zh/capabilities/interaction-loop.md`
- 新建：`seeds/en/knowledge/interaction-observability.md`
- 新建：`seeds/zh/knowledge/interaction-observability.md`
- 修改：`seeds/en/knowledge/INDEX.md:16-38`
- 修改：`seeds/zh/knowledge/INDEX.md` 对应表格

**接口**

- 消费：`seeds/en/capabilities/isolated-environment.md` 的字段结构；`seeds/en/knowledge/agent-maintenance.md` 的知识包头部结构。
- 产出：能力 id `capability/interaction-loop`；知识 id `knowledge/interaction-observability`；回路段标题 `## Feedback loop` 与 `## 反馈回路`，供 T3、T4 引用。

**验收**

- [x] 能力正文覆盖回路定义、交互形态、实例化步骤、降级与反例，不含具体平台实现。
- [x] 知识包按「问题、模式、权衡、验证、反例」组织，覆盖视觉界面、CLI/TUI、协议三类。
- [x] 四个新增文件在 en/zh 两侧同名成对，知识索引两侧均已登记。

**验证**

- 命令：`scripts/verify-seeds.sh --strict`
- 期望：0 errors、0 warnings，新增文件出现在 checked 计数中。

**依赖 / 规模**：无 / M

- [x] 步骤 1：写英文能力定义，字段使用 `id`、`kind`、`summary`、`triggers`、`questions`、`research`、`generates`、`verify`。
- [x] 步骤 2：写中文能力镜像，保持标题数量与列表条目一致。
- [x] 步骤 3：写英文知识包，正文给出三类交互形态的驱动、观测、证据与判据，避免出现具体技术栈名。
- [x] 步骤 4：写中文知识镜像。
- [x] 步骤 5：在两个 `INDEX.md` 的知识表中各加一行，使用 `` `interaction-observability.md` `` 反引号格式。
- [x] 步骤 6：运行 `scripts/verify-seeds.sh --strict`，确认无缺失镜像与索引错误。

## T2 新增 TST-10 并接入 build/hunt/review

**文件**

- 修改：`seeds/en/rules/by-concern/testing.md:9-17`、`:70-96`
- 修改：`seeds/zh/rules/by-concern/testing.md:9-17`、`:70-96`
- 修改：`seeds/en/skills/build/SKILL.md:33-37`、`:44-62`
- 修改：`seeds/zh/skills/build/SKILL.md:33-37`、`:44-62`
- 修改：`seeds/en/skills/hunt/SKILL.md:26`
- 修改：`seeds/zh/skills/hunt/SKILL.md:26`
- 修改：`seeds/en/skills/review/SKILL.md:27`、`:66-74`
- 修改：`seeds/zh/skills/review/SKILL.md:27`、`:66-74`

**接口**

- 消费：T1 的 `capability/interaction-loop` 与回路段标题。
- 产出：规则编号 `TST-10`；build 新步骤编号；review 完成条件条目。T3 引用 `TST-10` 与 build 步骤。

**验收**

- [x] `testing.md` 版本升为 4，`updated: 2026-11-23`、`review_by: 2027-05-23`，`trigger` 增加开发交互功能场景。
- [x] TST-10 规定：交互类改动必须有可重复回路、每切片至少一份证据、一次性探针不入库、不可自动化时按 TST-09 移交。
- [x] build 在定义增量后新增「确认反馈回路」步骤；自测步骤要求每切片走回路并标证据级别。
- [x] hunt 第 0 步与 review 检查项各自引用 TST-10，不复制规则正文。

**验证**

- 命令：`scripts/verify-seeds.sh --strict`
- 期望：0 errors；`testing.md` 被 build 与 review 技能引用，不报 `load_via=skill` 未引用错误。

**依赖 / 规模**：T1 / M

- [x] 步骤 1：在 `testing.md` 末尾追加 TST-10，标题格式为 `## TST-10 <名称>`。
- [x] 步骤 2：把 `version` 从 3 改为 4，更新 `updated` 与 `review_by`，扩展 `trigger`。
- [x] 步骤 3：中文 `testing.md` 做等价修改，保持三段结构与条目数量一致。
- [x] 步骤 4：在 `build` 的步骤 2 后插入「确认反馈回路」，原步骤 3-10 顺延；把原自测步骤改为每切片走回路并附证据。
- [x] 步骤 5：中文 `build` 做等价修改。
- [x] 步骤 6：在 `hunt` 第 0 步补充交互缺陷的驱动与观测确认；中文同步。
- [x] 步骤 7：在 `review` 的检查优先级与完成条件中补充「交互改动核对 TST-10 证据」；中文同步。
- [x] 步骤 8：运行 `scripts/verify-seeds.sh --strict`。

## T3 接入 init、环境协议与升级提示

**文件**

- 修改：`seeds/en/skills/init/SKILL.md:33`、`:114`
- 修改：`seeds/zh/skills/init/SKILL.md:23`、`:84`
- 修改：`protocols/en/environment.md:10-17`、`:39-43`
- 修改：`protocols/zh/environment.md:10-17`、`:39-43`
- 修改：`protocols/en/upgrade-seeds.md:10-14`、`:26-33`
- 修改：`protocols/zh/upgrade-seeds.md:10-14`、`:26-33`
- 修改：`seeds/en/capabilities/dev-environment.md:46-48`
- 修改：`seeds/zh/capabilities/dev-environment.md:46-48`

**接口**

- 消费：T2 的 `TST-10`；T1 的回路段标题与能力 id。
- 产出：`.agent/environment.md` 的回路段内容要求（启动/热更新、驱动、观测与证据、日志、脚本路径、实际跑通结果）；T4 的校验依赖该段标题。

**验收**

- [x] init 完成条件要求环境记录含回路段，且初始化时实际执行一次并留下结果或降级原因。
- [x] 环境协议步骤 6 校验「质量门与回路均可执行」，禁止只登记命令不执行。
- [x] 升级协议在旧项目缺少回路段时输出待补清单，不阻塞、不改写用户文件。
- [x] `dev-environment` 边界指向 `capability/interaction-loop`，不重复回路定义。

**验证**

- 命令：`scripts/verify-seeds.sh --strict`；`rg -n "Feedback loop|反馈回路" protocols seeds`
- 期望：校验通过；en/zh 协议与技能均命中回路段要求。

**依赖 / 规模**：T2 / M

- [x] 步骤 1：修改 `init` 英文完成条件与步骤 3，列出回路段必填项与实际跑通要求。
- [x] 步骤 2：同步中文 `init`。
- [x] 步骤 3：修改 `protocols/en/environment.md` 步骤 6 与禁止段，加入回路可执行校验与降级登记。
- [x] 步骤 4：同步中文环境协议。
- [x] 步骤 5：在 `upgrade-seeds.md` 前置或分类中增加旧项目回路段检测与待补提示；中文同步。
- [x] 步骤 6：修改 `dev-environment` 边界的英文与中文表述。
- [x] 步骤 7：核查 `adapters/en/*.md` 与 `adapters/zh/*.md` 是否描述 environment 或 upgrade 步骤；只引用 maintenance/evolve 时无需修改，并把核查结论写入交付摘要。

## T4 扩展实例化校验与夹具负例

**文件**

- 修改：`scripts/verify-instantiation.sh:95-127`、`:336-345`
- 修改：`tests/fixtures/golden/.agent/profile.yaml:1`、`:5-6`
- 修改：`tests/fixtures/golden/.agent/environment.md:1-11`
- 修改：`scripts/test-fixtures.sh:88-99`

**接口**

- 消费：T3 的回路段标题；golden profile 的 `seed_version` 与 `project.type`。
- 产出：函数 `check_interaction_loop(profile)`；失败信息包含 `missing feedback loop section`。

**验收**

- [x] 新增函数读取 `seed_version`；`>= 1.6.0` 且缺回路段时 fail，旧版本 warn，无 profile 时跳过。
- [x] 函数同时接受 `## Feedback loop` 与 `## 反馈回路`。
- [x] golden fixture 升到 1.6.0 并含回路段，`scripts/test-fixtures.sh` 通过。
- [x] 新增负例：复制 golden、删除回路段后，`verify-instantiation.sh` 必须失败并命中回路段错误。

**验证**

- 命令：`scripts/test-fixtures.sh`
- 期望：`OK fixtures: golden passes, broken is rejected, commit-msg behaves correctly`。

**依赖 / 规模**：T3 / M

- [x] 步骤 1：在 `check_states` 后新增 `check_interaction_loop(profile)`，按版本分支决定 fail 或 warn。
- [x] 步骤 2：在入口调用区加入该函数。
- [x] 步骤 3：更新 golden profile 的 `seed_version` 与 `ui.has_ui`。
- [x] 步骤 4：在 golden `environment.md` 增加 `## Feedback loop` 段，写启动、驱动、观测、证据与日志。
- [x] 步骤 5：在 `test-fixtures.sh` 增加临时目录负例，删除段后断言失败信息。
- [x] 步骤 6：运行 `scripts/test-fixtures.sh`。

## T5 版本、导航与变更记录

**文件**

- 修改：`SEEDS_VERSION`
- 修改：`CHANGELOG.md:5` 上方
- 修改：`CHANGELOG.zh.md:5` 上方
- 修改：`README.md:5`、`:91-105`
- 修改：`README.zh.md:5`、`:91-105`
- 修改：`CAPABILITIES.md:55-66`
- 修改：`CAPABILITIES.zh.md:55-66`
- 修改：`AGENTS.md:11`
- 修改：`AGENTS.zh.md:11`

**接口**

- 消费：T1-T4 的最终文件与规则编号。
- 产出：公开版本 `1.6.0`；导航与目录职责描述。

**验收**

- [x] `SEEDS_VERSION` 为 `1.6.0`，两个 CHANGELOG 都有 `## 1.6.0` 条目。
- [x] 两个 README 徽章为 `seeds-1.6.0`，产物树包含 `.agent/environment.md`。
- [x] 两个 CAPABILITIES 的能力导航列出交互反馈回路；两个 AGENTS 的 capability 职责加入回路边界。

**验证**

- 命令：`scripts/check-format.sh && scripts/verify-seeds.sh --strict && scripts/test-fixtures.sh`
- 期望：三条命令退出码均为 0。

**依赖 / 规模**：T4 / S

- [x] 步骤 1：把 `SEEDS_VERSION` 改为 `1.6.0`。
- [x] 步骤 2：在两个 CHANGELOG 顶部写 1.6.0 条目，列能力、知识包、TST-10、init/协议、校验与兼容口径。
- [x] 步骤 3：同步两个 README 的版本徽章与产物树。
- [x] 步骤 4：在两个 CAPABILITIES 增加能力行，说明触发、动作与产物。
- [x] 步骤 5：在两个 AGENTS 的 capability 职责段加入「interaction-loop 只定义回路与降级，不存项目证据」。
- [x] 步骤 6：运行三条校验命令，记录实际输出。
