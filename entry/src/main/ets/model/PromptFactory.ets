import { AgentForm, AgentReport, AgentStep } from './AgentTypes';

function normalizeText(value: string, fallback: string): string {
  const current = value.trim();
  if (current.length === 0) {
    return fallback;
  }
  return current;
}

export function createFallbackReport(form: AgentForm): AgentReport {
  const painPoint = normalizeText(form.painPoint, 'OpenHarmony 北向应用开发者缺少可复用的 AI 落地方案');
  const scenario = normalizeText(form.scenario, '面向 OpenHarmony 生态的 AI 创意申报和原型设计');
  const deviceType = normalizeText(form.deviceType, 'phone、tablet、2in1、wearable');
  const aiMode = normalizeText(form.aiMode, '云端大模型 + 端侧规则 Agent');
  const tokenBudget = normalizeText(form.tokenBudget, '单次生成 2500 tokens 以内');

  const steps: AgentStep[] = [
    {
      id: '01',
      title: '需求理解 Agent',
      description: `抽取痛点、目标用户、设备形态和限制条件，形成结构化任务。当前痛点：${painPoint}`,
      risk: '避免上传真实姓名、手机号、精确位置和业务密钥',
      apiHints: ['ArkUI', 'AppStorage', 'TextInput', 'TextArea']
    },
    {
      id: '02',
      title: 'OpenHarmony 能力匹配 Agent',
      description: `围绕 ${deviceType} 选择网络、通知、位置、传感器、日历或文件能力，输出可开发的北向应用链路。`,
      risk: '只申请场景必须权限，权限原因要与用户价值一致',
      apiHints: ['ohos.net.http', 'module.json5', 'requestPermissions']
    },
    {
      id: '03',
      title: '隐私安全 Agent',
      description: '在端侧先压缩上下文并移除敏感字段，只把必要的抽象需求发送给模型。',
      risk: 'API Key 不落盘，不在日志中输出模型凭据',
      apiHints: ['内存态配置', '脱敏策略', '失败降级']
    },
    {
      id: '04',
      title: 'Token 预算 Agent',
      description: `按 ${tokenBudget} 规划输入、系统提示词、上下文和输出，优先复用固定模板。`,
      risk: '超出预算时先压缩上下文，再降低输出长度',
      apiHints: ['prompt cache', 'context summarize', 'temperature']
    },
    {
      id: '05',
      title: '评审材料 Agent',
      description: `把 ${scenario} 转化为可复制的成果描述、演示脚本、GitHub 证明和影响力说明。`,
      risk: '证明材料必须与真实代码和演示一致',
      apiHints: ['Markdown', 'README', 'AI_CONCEPT']
    }
  ];

  return {
    ideaTitle: 'OH-AI FlowPilot：OpenHarmony 北向 AI Agent 创意工坊',
    valueProposition: `面向 ${scenario}，用 ${aiMode} 把模糊创意转化为可开发、可演示、可评审的 OpenHarmony 北向应用方案。`,
    coreFlow: [
      '输入业务痛点、目标设备、AI 模式和 Token 预算',
      '端侧规则 Agent 清洗上下文并形成结构化提示词',
      '调用 OpenAI-Compatible 模型或本地降级逻辑生成方案',
      '输出 OpenHarmony 能力映射、权限风险、Agent 流程和评审描述',
      '把生成内容复制到申报表、README 或 GitHub 项目说明'
    ],
    keyAbilities: [
      'ArkUI 声明式页面构建',
      'Stage Model EntryAbility',
      'ohos.net.http 网络请求',
      'module.json5 INTERNET 权限声明',
      '端侧规则 Agent 降级',
      'OpenAI-Compatible Chat Completions 接入'
    ],
    agentSteps: steps,
    tokenPlan: [
      '系统提示词：500 到 900 tokens，用于约束 OpenHarmony、隐私和输出格式',
      '用户输入：800 到 1500 tokens，用于痛点、设备、场景和预算',
      '模型输出：1200 到 2000 tokens，用于方案、流程、权限和证明材料',
      '缓存策略：固定能力清单、评审模板和安全规则可复用',
      '降级策略：无 API Key 或网络失败时使用端侧规则 Agent 保证演示可用'
    ],
    demoScript: '打开应用后输入 OpenHarmony 北向应用痛点，选择设备形态和 AI 模式，点击生成。应用会输出完整 Agent 工作流、权限说明、Token Plan 和可复制的评审成果描述。',
    proofText: '我构建了一个基于 OpenHarmony 北向能力的 AI Agent 创意工坊。它能自动把开发者输入的业务痛点转化为 OpenHarmony 应用方案，完成能力映射、权限风险审查、Token 预算规划、演示脚本和 GitHub 证明材料生成。该应用支持 OpenAI-Compatible 模型调用，也支持无 Key 的本地规则 Agent 降级，适合比赛申报、课堂展示和企业内部原型评审。它将 AI 从单纯对话升级为面向 OpenHarmony 设备生态的工程化 Agent 工作流，可显著缩短创意评估、方案编写和原型设计时间。',
    risks: [
      'API Key 只保存在页面内存状态，不进行本地持久化',
      '真实用户隐私数据应在端侧脱敏后再进入模型上下文',
      '网络失败时返回本地规则 Agent 结果，避免演示中断',
      '所有评审证明应与仓库代码、运行截图和演示视频保持一致'
    ]
  };
}

export function formatReport(report: AgentReport): string {
  let stepsText = '';
  for (let index = 0; index < report.agentSteps.length; index++) {
    const step = report.agentSteps[index];
    stepsText += `${step.id}. ${step.title}\n${step.description}\n风险控制：${step.risk}\n北向能力提示：${step.apiHints.join('、')}\n\n`;
  }

  return `# ${report.ideaTitle}\n\n## 价值主张\n${report.valueProposition}\n\n## 核心流程\n${report.coreFlow.map((item: string, index: number) => `${index + 1}. ${item}`).join('\n')}\n\n## OpenHarmony 北向能力\n${report.keyAbilities.map((item: string) => `- ${item}`).join('\n')}\n\n## 多 Agent 协作流程\n${stepsText}## Token Plan\n${report.tokenPlan.map((item: string) => `- ${item}`).join('\n')}\n\n## 演示脚本\n${report.demoScript}\n\n## 可复制成果描述\n${report.proofText}\n\n## 风险与合规\n${report.risks.map((item: string) => `- ${item}`).join('\n')}`;
}

export function buildAgentPrompt(form: AgentForm): string {
  return `请生成一份 OpenHarmony 北向应用开发 + AI 的高级创意方案。\n\n痛点：${normalizeText(form.painPoint, '未填写')}\n场景：${normalizeText(form.scenario, '未填写')}\n设备形态：${normalizeText(form.deviceType, '未填写')}\nAI 模式：${normalizeText(form.aiMode, '未填写')}\nToken 预算：${normalizeText(form.tokenBudget, '未填写')}\n\n必须包含：\n1. 项目名称和一句话介绍。\n2. 解决的核心痛点。\n3. OpenHarmony 北向能力映射。\n4. 多 Agent 或 AI 工作流。\n5. Token Plan。\n6. 隐私与权限控制。\n7. 100 字以上可复制到评审表单的成果描述。\n8. GitHub 证明材料建议。\n\n输出请使用中文 Markdown。`;
}
