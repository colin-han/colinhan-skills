---
name: requirement-clarify
description: Systematically clarify and document requirements through structured questioning when users describe new features or functionality needs. Use when users describe requirements like "I want to add...", "I need to implement...", "Help me build...". Uses AskUserQuestion tool to progressively gather requirement details and generate comprehensive requirement documentation focused on requirement analysis (background, goals, functional scope, user experience, and acceptance criteria).
---

# Requirement Clarification

Systematically clarify user requirements through structured, progressive questioning and generate comprehensive requirement documentation.

## Overview

This skill helps transform initial requirement descriptions into detailed, well-structured requirement documents by:
1. Detecting when users are describing requirements for new features
2. Asking progressive, context-aware questions to clarify details
3. Organizing collected information into clear requirement documentation
4. Adapting depth and focus based on requirement complexity

## When This Skill Triggers

This skill automatically activates when users describe requirements, such as:
- "我想添加一个用户登录功能"
- "帮我实现一个数据导出的功能"
- "我需要构建一个仪表板来展示统计数据"
- "帮我开发一个文件上传模块"

## Workflow

### Phase 1: Initial Understanding

When triggered, immediately acknowledge the user's requirement and begin the clarification process:

```
我来帮你梳理这个需求。让我通过几个问题来了解更多细节。
```

Then use **AskUserQuestion** tool to ask 2-4 high-level questions covering:
- Core objective: What problem does this solve?
- Target users: Who will use this feature?
- Key constraints: Any technical, time, or scope constraints?
- Success criteria: How to measure if it's successful?

**Example questions:**
- "这个功能的核心目标是什么？要解决什么问题？"
- "主要的使用者是谁？他们在什么场景下会使用？"
- "有没有技术栈、性能或安全方面的特殊要求？"
- "如何判断这个功能是否成功实现了预期目标？"

### Phase 2: Deep Dive (Flexible Depth)

Based on Phase 1 answers, determine if additional rounds of questions are needed:

**Simple requirements** (1-2 clear features): Skip to Phase 3
**Medium complexity** (multiple features or unclear scope): Ask 1 more round
**Complex requirements** (multiple integrations or ambiguous scope): Ask 2 more rounds

Use **AskUserQuestion** for each round, focusing on:

**Round 2 - Functional Details:**
- Specific features and capabilities
- User workflows and interaction patterns
- Data requirements (input/output)
- Integration points

**Round 3 - Edge Cases & Validation (if needed):**
- Error handling expectations
- Boundary conditions
- Acceptance criteria specifics
- UX requirements (if applicable)

**Guideline:** Each AskUserQuestion call should contain 2-4 questions. Keep questions focused and relevant to previous answers.

### Phase 3: Document Generation

After gathering sufficient information, confirm with the user where to save the document:

```
我已经收集了足够的信息。在生成文档之前，请问你希望将需求文档保存在哪里？
```

Use **AskUserQuestion** to ask about save location, suggesting:
- `.claude/logs/` (if project follows this convention)
- `docs/requirements/` (common for team projects)
- Project-specific location based on existing structure

Then generate the requirement document using the template from `assets/requirement-template.md` and save it to the specified location with filename: `requirement-{feature-name}-{timestamp}.md`

Finally, confirm with the user:
```
需求文档已生成并保存在 {path}。文档包含了我们讨论的所有要点。你可以查看并补充任何遗漏的内容。
```

## Document Structure

The generated requirement document should focus on **requirement analysis** rather than technical implementation. Include:

**Always include:**
- Requirement overview (background, objective, target users)
- Functional requirements (core features, scope)
- Acceptance criteria

**Include when relevant:**
- User experience requirements (if UX is important)
- Non-functional requirements (performance, security if mentioned)
- Out of scope (what's explicitly not included)

**Avoid including:**
- Technical implementation details
- Risk analysis and mitigation plans
- Detailed project timelines
- Resource allocation

See `assets/requirement-template.md` for the document template.

## Question Guidelines

When using **AskUserQuestion**:

1. **Progressive disclosure**: Start broad, then drill down
2. **Context-aware**: Tailor follow-up questions based on previous answers
3. **Avoid redundancy**: Don't re-ask what's already clear
4. **Stay focused**: Each question should relate to requirement understanding, not implementation
5. **Use Chinese**: All interactions should be in Chinese
6. **Concise options**: Keep option labels to 3-5 words when possible

For detailed question templates by category, see `references/question-templates.md`

## Tips for Effective Clarification

- **Listen first**: Don't assume - ask about specifics
- **Confirm understanding**: Paraphrase key points back to user before moving to next phase
- **Adapt depth**: Simple requirements don't need exhaustive questioning
- **Focus on "what" not "how"**: Clarify what's needed, not how to build it
- **Document iteratively**: Users can always update the document later

## Resources

- **references/question-templates.md**: Detailed question templates organized by requirement dimensions
- **assets/requirement-template.md**: Markdown template for requirement documents
