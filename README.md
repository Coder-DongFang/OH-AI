# OH-AI FlowPilot

OH-AI FlowPilot 是一个面向 OpenHarmony 北向应用开发的 AI Agent 创意原型。应用把“场景输入、北向能力匹配、权限风险评估、Token 成本规划、演示话术生成”整合成一条可交互流程，帮助开发者快速把 AI 能力落地到 OpenHarmony 手机、平板、2in1、穿戴等终端应用中。

## 高级创意

应用定位为 OpenHarmony 北向 AI Agent 创意工坊。开发者输入目标场景、设备形态和痛点，应用会调用 OpenAI-Compatible 模型或本地规则 Agent，生成完整的北向应用方案，包括用户价值、核心链路、关键 HarmonyOS/OpenHarmony 能力、权限说明、Token Plan、演示脚本和 GitHub 证明材料。

## 核心痛点

- **AI 落地难**：很多方案只停留在聊天机器人，缺少和 OpenHarmony 北向 API、权限、设备形态结合的工程路径。
- **评审材料难写**：比赛或项目申报通常要求说明 Agent 成果、Token 消耗、影响力证明和 GitHub 链接。
- **隐私风险难控**：开发者不知道哪些数据适合上云，哪些应在端侧处理。
- **成本不可见**：缺少面向 Agent 工作流的 Token 预算与降本策略。

## 核心逻辑流

1. **场景采集**：输入用户痛点、目标设备、AI 模式和预算。
2. **能力映射**：把场景映射到 OpenHarmony 北向能力，如网络、通知、日历、传感器、位置、多端协同等。
3. **Agent 规划**：拆解为意图理解、上下文整理、能力编排、风险审查、输出生成五个步骤。
4. **Token 规划**：估算提示词、上下文、模型输出、缓存复用和降级策略。
5. **证明生成**：自动生成可粘贴到评审表单的描述、演示脚本和 GitHub 项目说明。

## 项目结构

```text
.
├── AppScope
│   └── app.json5
├── entry
│   ├── build-profile.json5
│   ├── hvigorfile.ts
│   └── src/main
│       ├── ets
│       │   ├── entryability/EntryAbility.ets
│       │   ├── model/AgentTypes.ets
│       │   ├── model/PromptFactory.ets
│       │   ├── pages/Index.ets
│       │   └── services/AiAgentService.ets
│       ├── module.json5
│       └── resources
├── AI_CONCEPT.md
├── build-profile.json5
├── hvigorfile.ts
└── oh-package.json5
```

## 使用方式

1. 使用 DevEco Studio 打开本目录。
2. 同步工程依赖。
3. 在模拟器或真机运行 `entry` 模块。
4. 如需真实模型能力，在应用内填写 OpenAI-Compatible endpoint、API Key 和模型名。
5. 不填写 API Key 时，应用会使用本地规则 Agent 生成方案，便于无网演示。

## API 说明

默认 endpoint 使用 OpenAI-Compatible Chat Completions 格式：

```text
POST /v1/chat/completions
```

请求体包含 `model`、`messages`、`temperature`。API Key 只保存在页面内存状态中，示例项目不会持久化密钥。

## 评审可用描述

我构建了一个基于 OpenHarmony 北向能力的 AI Agent 创意工坊。它能自动把开发者输入的业务痛点转化为 OpenHarmony 应用方案，完成能力映射、权限风险审查、Token 预算规划、演示脚本和 GitHub 证明材料生成。核心价值是把 AI 从单纯对话升级为面向 OpenHarmony 设备生态的工程化 Agent 工作流，可显著缩短创意申报、原型设计和技术评审准备时间。

## 许可证

Apache-2.0
