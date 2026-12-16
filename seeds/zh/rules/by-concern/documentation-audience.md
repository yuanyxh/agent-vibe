---
id: seed/rule/concern-documentation-audience
kind: rule
version: 1
updated: 2026-12-16
review_by: 2027-03-16
status: active
load: on-demand
trigger: 编写或修改文档、README、接口说明、操作指南、变更记录、Agent 契约与 Markdown 文件时
load_via: skill
skills: [build, review, learn]
summary: 人类文档与 Agent 文档分工、共享事实单一权威源
applies_when: { project.type: any }
requires: []
grow: on-init
emits: rule/skill
verify: 每条规则可用文档检查或人工审查判定
---

# 文档受众规则

## DOC-15 人类文档与 Agent 文档分工

**规则**：人类文档向人说明用途、操作与原因；Agent 文档承载加载索引、常驻约束与工作循环。每篇文档只声明一类受众，不默认一篇同时服务两类。

**禁止**：把完整规则正文写进人类文档；把使用教程写进 Agent 契约；让一篇文档同时充当用户指南与 Agent 契约。

**验证**：每篇文档能指明一类受众；人只读人类文档能完成首次使用，Agent 只读契约能恢复工作。

## DOC-16 共享事实单一权威源

**规则**：命令、路径、接口或配置事实只在一处权威文档中完整出现；另一受众的文档用路径或链接引用，不复制正文。

**禁止**：同一事实在人类文档与 Agent 文档各写一份导致漂移；在两份文档间复制段落。

**验证**：修改一条命令只需改一处；检索该事实只得到一处完整定义。
