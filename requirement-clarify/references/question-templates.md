# Question Templates for Requirement Clarification

This document provides detailed question templates organized by requirement dimensions. Use these as reference when crafting questions with AskUserQuestion.

## Table of Contents
- Core Understanding
- Functional Requirements
- User Experience
- Acceptance Criteria
- Technical Context
- Scope & Boundaries

---

## Core Understanding

These questions establish the foundation of the requirement.

### Objective & Problem
- "这个功能的核心目标是什么？要解决什么问题？"
- "为什么需要这个功能？现在的痛点是什么？"
- "期望通过这个功能达到什么效果？"
- "如果没有这个功能，会有什么影响？"

### Target Users
- "主要的使用者是谁？（团队内部/外部用户/管理员/等）"
- "不同用户角色对这个功能的需求有什么差异？"
- "预计有多少用户会使用这个功能？"

### Success Criteria
- "如何判断这个功能是否成功实现了预期目标？"
- "有哪些关键指标可以衡量这个功能的效果？"
- "用户在使用后应该能够完成哪些任务？"

---

## Functional Requirements

These questions clarify what the feature should do.

### Core Features
- "这个功能的核心能力有哪些？（列举2-5个最重要的）"
- "用户可以通过这个功能完成哪些操作？"
- "有哪些必须实现的功能？哪些是可选的？"
- "功能的优先级如何排序？"

### Data & Information
- "这个功能需要处理哪些数据？（输入/输出）"
- "数据从哪里来？需要存储在哪里？"
- "是否需要与现有数据库或API集成？"
- "数据量级大概是多少？"

### Workflows
- "用户使用这个功能的典型流程是什么？（从开始到结束）"
- "是否有多个使用场景？每个场景的流程有什么不同？"
- "在使用过程中，用户需要做哪些决策？"

### Integration Points
- "这个功能需要与哪些现有模块或服务交互？"
- "是否依赖第三方服务或API？"
- "其他系统是否需要调用这个功能？"

---

## User Experience

These questions focus on how users interact with the feature.

### Interaction Patterns
- "用户如何触发或访问这个功能？（按钮/菜单/快捷键/等）"
- "主要的交互方式是什么？（表单/拖拽/命令行/等）"
- "是否需要多步骤的引导流程？"

### Feedback & Communication
- "用户执行操作后，应该看到什么反馈？"
- "如果操作失败，应该如何提示用户？"
- "是否需要进度指示器或加载状态？"

### Accessibility & Responsiveness
- "是否需要支持移动端？"
- "有无特殊的可访问性要求？（键盘导航/屏幕阅读器/等）"
- "是否需要考虑国际化？"

---

## Acceptance Criteria

These questions define when the requirement is complete.

### Functional Acceptance
- "如何验证这个功能正常工作？"
- "有哪些关键测试场景必须通过？"
- "边界情况下功能应该如何表现？"

### Quality Criteria
- "是否有性能要求？（响应时间/吞吐量/等）"
- "是否有安全性要求？（认证/授权/数据加密/等）"
- "是否有可靠性要求？（容错/重试/等）"

### Completion Definition
- "满足哪些条件可以认为这个需求已经完成？"
- "是否需要文档或培训材料？"
- "是否需要通过特定的评审或审批？"

---

## Technical Context

These questions gather technical information when relevant (use sparingly).

### Existing System
- "现有系统的技术栈是什么？"
- "是否有必须遵循的技术约束或标准？"
- "是否有性能瓶颈需要考虑？"

### Compatibility
- "是否需要兼容现有功能或数据？"
- "是否需要数据迁移？"
- "是否有向后兼容性要求？"

---

## Scope & Boundaries

These questions define what's included and excluded.

### In Scope
- "这个功能的范围包括哪些部分？"
- "第一阶段需要实现哪些功能？"
- "是否有必须在初始版本中包含的功能？"

### Out of Scope
- "有哪些相关功能是明确不包括的？"
- "有哪些可以延后到未来版本的功能？"
- "与其他需求的边界在哪里？"

### Dependencies & Blockers
- "这个功能依赖哪些前置条件？"
- "是否有任何阻塞因素需要先解决？"
- "是否需要等待其他团队或资源？"

---

## Tips for Using These Templates

1. **Don't ask everything**: Select 2-4 most relevant questions per round
2. **Adapt to context**: Modify question wording based on user's domain and terminology
3. **Follow the conversation**: Let previous answers guide which questions to ask next
4. **Stay requirement-focused**: Avoid diving into implementation details unless absolutely necessary
5. **Use Chinese**: All questions should be in Chinese when interacting with users
6. **Be specific**: Tailor generic questions to the specific requirement being discussed

Example of adapting a generic question:
- Generic: "这个功能的核心目标是什么？"
- Adapted for login feature: "用户登录功能的核心目标是什么？是为了权限控制、个性化体验，还是其他原因？"
