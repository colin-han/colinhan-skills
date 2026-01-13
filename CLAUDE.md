# Claude Code Skills 开发指南

本文档定义了在这个项目中开发Claude Code Skills的规范和最佳实践。

## 通用规范

### 交互语言
* 总是用中文和我交互
* 代码注释和文档使用中文
* 技术术语和代码标识符保持原文

### 包管理
* Node包管理使用 `volta run yarn` 命令
* Python包使用虚拟环境：`python3 -m venv venv && source venv/bin/activate`
* 不要使用全局安装，避免污染系统环境

### 工作记录
* 总是把当前任务的总结保存到 `.claude/logs` 目录下
* 文件命名格式：`{任务描述}-{YYYYMMDD}.md`
* 包含：任务目标、实现过程、遇到的问题、解决方案、结果

### 代码质量

#### TypeScript
* 不要使用 `any` 类型
* 优先使用类型推断，必要时明确标注类型
* 使用接口（interface）定义数据结构

#### Git提交
* 禁止使用 `--no-verify` 提交代码
* 提交信息使用中文，格式：`<类型>: <简短描述>`
  - 类型：feat（新功能）、fix（修复）、docs（文档）、refactor（重构）、test（测试）
* 每次提交前确保代码通过lint检查

## Skill开发规范

### 文件组织

#### 必需文件
```
<skill-name>/
└── SKILL.md                # 必需，包含YAML frontmatter和指导内容
```

#### 可选资源
```
<skill-name>/
├── scripts/                # 可执行脚本
│   ├── *.py               # Python脚本
│   └── *.sh               # Shell脚本
├── references/             # 参考文档
│   └── *.md               # Markdown文档
└── assets/                 # 资源文件
    ├── templates/         # 模板文件
    └── examples/          # 示例文件
```

### SKILL.md编写规范

#### Frontmatter（必需）

```yaml
---
name: skill-name                    # 必需，与目录名一致
description: |                      # 必需，详细描述
  完整描述skill的功能和使用场景。
  必须包含：
  1. 功能说明
  2. 何时使用（触发场景）
  3. 主要特性
---
```

**Description编写要点**：
- 这是触发skill的主要依据，必须详细完整
- 包含所有"何时使用"的信息
- 列举具体的触发词或场景
- 说明skill提供的核心价值

#### Body结构

推荐使用以下结构之一：

**1. Workflow-Based（适合流程型）**
```markdown
## Overview
## When This Skill Triggers
## Workflow
### Phase 1: [阶段名]
### Phase 2: [阶段名]
## Guidelines
## Resources
```

**2. Task-Based（适合工具集）**
```markdown
## Overview
## Quick Start
## Core Capabilities
### Task 1: [任务名]
### Task 2: [任务名]
## Advanced Usage
## Resources
```

### 内容编写原则

#### 1. 简洁至上
- 默认假设：Claude已经很聪明
- 只添加Claude不知道的信息
- 每段内容都要能证明其token成本的合理性
- 用简洁示例替代冗长解释

#### 2. 渐进式披露
- **SKILL.md**：保持在500行以内，只包含核心流程和指导
- **references/**：详细文档，Claude按需加载
- **scripts/**：确定性操作，可直接执行无需加载到上下文

#### 3. 使用祈使语气
- 所有指令使用祈使/不定式形式
- 例如："Use AskUserQuestion to..." 而非 "You should use..."
- 保持指令清晰、直接、可执行

#### 4. 提供恰当的自由度

**高自由度（文本指令）**：
- 多种方法都有效
- 需要根据上下文判断
- 启发式方法

**中等自由度（伪代码/参数化脚本）**：
- 有首选模式但允许变化
- 配置影响行为
- 可以适配不同场景

**低自由度（具体脚本）**：
- 操作易出错需要精确执行
- 一致性至关重要
- 必须遵循特定顺序

### References文件规范

#### 何时使用references
- 详细的API文档
- 数据schema定义
- 详细的问题模板
- 领域知识库
- 长篇工作流程指南

#### 组织方式
- 按主题或领域分文件
- 大文件（>100行）在顶部包含目录
- 从SKILL.md明确引用
- 说明何时应该读取

#### 示例引用
```markdown
For detailed question templates by category, see `references/question-templates.md`

**For tracked changes**: See `references/redlining.md`
**For OOXML details**: See `references/ooxml.md`
```

### Scripts编写规范

#### 何时使用scripts
- 需要确定性可靠的操作
- 相同代码被重复编写
- 复杂的数据处理逻辑
- 需要精确控制的操作

#### 脚本要求
- 必须经过测试验证
- 包含清晰的docstring或注释
- 错误处理要完善
- 提供使用示例

#### Python脚本模板
```python
#!/usr/bin/env python3
"""
简短描述这个脚本的功能

Usage:
    python script_name.py <arg1> <arg2>
"""

def main():
    """主函数"""
    pass

if __name__ == "__main__":
    main()
```

### Assets组织规范

#### 何时使用assets
- 输出模板（文档模板、代码模板）
- 图片、图标、字体等资源
- 样板项目结构
- 预定义配置文件

#### 组织结构
```
assets/
├── templates/              # 模板文件
│   ├── document.md
│   └── config.json
├── boilerplate/           # 样板代码
│   └── hello-world/
└── resources/             # 其他资源
    ├── images/
    └── fonts/
```

## 问题调查流程

当需要调查代码问题时，严格遵守以下流程：

1. **重现问题**：先重现问题，确认问题确实存在
2. **分析日志**：查看相关日志，收集错误信息
3. **查找根因**：通过日志和代码分析找到根本原因
4. **解决问题**：实施修复
5. **验证问题**：再次运行，确认问题已解决

**重要**：在重现问题之前不要猜测根源，必须通过实际运行来确定。

## 开发流程

### 1. 创建新Skill

```bash
# 方法1：使用skill-creator（推荐）
在Claude Code中使用 /skill-creator

# 方法2：手动创建
mkdir -p <skill-name>/{scripts,references,assets}
touch <skill-name>/SKILL.md
```

### 2. 编写和测试

1. 编写SKILL.md和必要的resources
2. 在项目目录中测试（可以手动触发）
3. 迭代改进直到满意

### 3. 发布

```bash
./scripts/publish.sh <skill-name>
```

### 4. 验证

1. 重启Claude Code或使用 `/skills reload`
2. 在实际场景中测试skill
3. 根据反馈继续迭代

### 5. 记录

在 `.claude/logs` 中创建开发总结文档：
- 设计决策
- 遇到的挑战
- 解决方案
- 使用示例

## 常见问题

### Q: SKILL.md应该包含多少内容？
A: 保持在500行以内。如果超过，考虑将内容移到references中。

### Q: 何时使用scripts vs 直接在SKILL.md中写代码？
A: 如果代码会被重复编写或需要确定性执行，使用scripts。

### Q: Description应该写多详细？
A: 非常详细。这是触发skill的主要依据，要包含所有触发场景和关键特性。

### Q: 如何组织大型skill？
A: 使用references按主题分文件，在SKILL.md中只保留导航和核心流程。

### Q: 是否需要README.md？
A: Skill目录中不需要。所有信息应该在SKILL.md中。

## 调试技巧

### 查看skill是否被加载
```bash
# 检查 ~/.claude/skills 目录
ls -la ~/.claude/skills

# 查看Claude Code日志
tail -f ~/.claude/logs/claude-code.log
```

### 测试skill触发
- 在对话中使用skill的触发词
- 观察Claude是否使用了skill
- 检查skill的行为是否符合预期

### 迭代开发
1. 修改skill源码
2. 重新发布：`./scripts/publish.sh <skill-name>`
3. 重新加载Claude Code
4. 测试并记录结果

## 代码审查清单

发布前检查：

- [ ] SKILL.md有完整的YAML frontmatter
- [ ] Description详细描述了触发场景
- [ ] 内容简洁，没有冗余信息
- [ ] 所有references文件都被引用
- [ ] Scripts都经过测试
- [ ] 没有硬编码的路径或敏感信息
- [ ] 使用中文注释和文档
- [ ] 遵循命名规范
- [ ] 创建了开发总结文档

## 资源和参考

- Skill Creator指南：使用 `/skill-creator` 查看
- Claude Code文档：https://docs.anthropic.com/claude-code
- 项目README：查看项目根目录的README.md

---

**维护**：这个文档应该随着项目演进持续更新
**最后更新**：2026-01-13
