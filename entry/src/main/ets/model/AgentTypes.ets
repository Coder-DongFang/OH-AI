export interface AgentForm {
  painPoint: string;
  scenario: string;
  deviceType: string;
  aiMode: string;
  tokenBudget: string;
}

export interface AgentStep {
  id: string;
  title: string;
  description: string;
  risk: string;
  apiHints: string[];
}

export interface AgentReport {
  ideaTitle: string;
  valueProposition: string;
  coreFlow: string[];
  keyAbilities: string[];
  agentSteps: AgentStep[];
  tokenPlan: string[];
  demoScript: string;
  proofText: string;
  risks: string[];
}

export class AiConfig {
  endpoint: string;
  apiKey: string;
  model: string;

  constructor(endpoint: string, apiKey: string, model: string) {
    this.endpoint = endpoint;
    this.apiKey = apiKey;
    this.model = model;
  }
}
