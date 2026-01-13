# Colin Han 的自定义 Claude Code Skills

这是我个人的Claude Code Skills开发项目。在这里开发、测试和管理自定义skills，验证后发布到 `~/.claude/skills` 供Claude Code使用。

## 项目结构

```
.
├── README.md                    # 项目说明文档
├── CLAUDE.md                    # 开发规范和指南
├── scripts/                     # 工具脚本
│   └── publish.sh              # 发布skill到用户目录
├── .claude/                    # Claude工作目录
│   └── logs/                   # 开发日志和总结
└── <skill-name>/               # Skill开发目录
    ├── SKILL.md                # Skill主文件
    ├── scripts/                # 可执行脚本（可选）
    ├── references/             # 参考文档（可选）
    └── assets/                 # 资源文件（可选）
```

## 已开发的Skills

### 1. requirement-clarify - 需求澄清

**功能**：系统化地澄清和记录需求，通过结构化提问挖掘需求细节。

**使用场景**：当描述新功能需求时自动触发

**主要特性**：
- 渐进式提问策略（2-3轮）
- 根据需求复杂度灵活调整深度
- 聚焦需求分析，避免过早涉及技术实现
- 自动生成结构化需求文档

**触发示例**：
- "我想添加一个用户登录功能"
- "帮我实现一个数据导出功能"
- "我需要构建一个仪表板"

**文件内容**：
- `SKILL.md` - 工作流程和指导
- `references/question-templates.md` - 6个维度的问题模板
- `assets/requirement-template.md` - 需求文档模板

## 快速开始

### 开发新Skill

1. **使用skill-creator创建**

```bash
# 在Claude Code中
使用 /skill-creator 并按照引导创建新skill
```

2. **手动创建skill目录结构**

```bash
mkdir -p <skill-name>/{scripts,references,assets}
touch <skill-name>/SKILL.md
```

3. **编写SKILL.md**

必须包含YAML frontmatter：

```yaml
---
name: skill-name
description: 详细描述skill的功能和触发场景
---
```

### 发布Skill

发布skill到 `~/.claude/skills` 目录：

```bash
# 发布指定的skill
./scripts/publish.sh requirement-clarify

# 发布所有skills
./scripts/publish.sh --all
```

发布过程会：
1. 验证skill结构
2. 打包skill文件
3. 复制到 `~/.claude/skills`
4. 如果已存在，提示更新并保留备份

### 测试Skill

1. 发布到用户目录后，重启Claude Code或使用 `/skills reload`
2. 通过触发场景测试skill是否正常工作
3. 检查skill的行为是否符合预期
4. 根据测试结果迭代改进

## 开发指南

### Skill设计原则

1. **简洁为王**：只包含Claude不知道的信息
2. **适当的自由度**：根据任务特性选择指令的具体程度
3. **渐进式披露**：
   - Metadata（name + description）- 始终在上下文
   - SKILL.md body - 触发时加载
   - Bundled resources - 按需加载

### 目录约定

- **scripts/** - 可执行代码（Python/Bash等），需要确定性操作时使用
- **references/** - 参考文档，Claude在工作时加载到上下文
- **assets/** - 输出资源，不加载到上下文但在输出中使用

### 命名规范

- Skill目录名：小写字母，使用连字符分隔（如：`requirement-clarify`）
- 文件名：小写字母，使用连字符或下划线
- YAML中的name字段：与目录名一致

## 维护和更新

### 更新已发布的Skill

1. 在项目目录中修改skill
2. 重新发布：`./scripts/publish.sh <skill-name>`
3. 脚本会自动检测更新并备份旧版本

### 版本管理

- 使用git管理skill源码
- 重要更新打tag标记版本
- 保持 `.claude/logs` 中的开发日志

### 备份

发布脚本会自动在 `~/.claude/skills/.backups` 创建备份：
```
.backups/
└── <skill-name>/
    ├── <skill-name>-20260113-163000.skill
    └── <skill-name>-20260113-150000.skill
```

## 工具脚本

### publish.sh

发布skill到用户目录的脚本。

**用法**：
```bash
./scripts/publish.sh <skill-name>           # 发布指定skill
./scripts/publish.sh --all                  # 发布所有skills
./scripts/publish.sh -h                     # 显示帮助
```

**选项**：
- `--force, -f` - 强制覆盖，不提示
- `--no-backup` - 不创建备份
- `--dry-run` - 模拟运行，不实际复制文件

## 参考资源

- [Claude Code Skills 文档](https://docs.anthropic.com/claude-code)
- [Skill Creator 指南]（使用 `/skill-creator` 查看）
- [示例 Skills](https://github.com/anthropics/claude-code-skills)

## 开发环境

- **Node包管理**：使用 `volta run yarn`
- **Python包管理**：使用虚拟环境
- **代码规范**：遵循 `CLAUDE.md` 中的规范

## License

个人使用

---

**维护者**：Colin Han
**最后更新**：2026-01-13
