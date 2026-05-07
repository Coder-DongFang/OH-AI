import http from '@ohos.net.http';
import { AgentForm, AiConfig } from '../model/AgentTypes';
import { buildAgentPrompt, createFallbackReport, formatReport } from '../model/PromptFactory';

interface ChatMessage {
  role: string;
  content: string;
}

interface ChatRequestBody {
  model: string;
  messages: ChatMessage[];
  temperature: number;
}

interface ChatChoiceMessage {
  content?: string;
}

interface ChatChoice {
  message?: ChatChoiceMessage;
  text?: string;
}

interface ChatCompletionResponse {
  choices?: ChatChoice[];
  output_text?: string;
  content?: string;
}

export class AiAgentService {
  async generate(form: AgentForm, config: AiConfig): Promise<string> {
    if (!this.canUseRemote(config)) {
      return formatReport(createFallbackReport(form));
    }

    const request = http.createHttp();
    try {
      const body: ChatRequestBody = {
        model: config.model.trim(),
        messages: [
          {
            role: 'system',
            content: '你是 OpenHarmony 北向应用架构师和 AI Agent 产品经理。请优先输出工程可落地方案，必须关注权限、隐私、Token 成本和评审证明。'
          },
          {
            role: 'user',
            content: buildAgentPrompt(form)
          }
        ],
        temperature: 0.72
      };

      const response = await request.request(config.endpoint.trim(), {
        method: http.RequestMethod.POST,
        header: {
          'Content-Type': 'application/json',
          'Authorization': `Bearer ${config.apiKey.trim()}`
        },
        extraData: JSON.stringify(body),
        connectTimeout: 30000,
        readTimeout: 60000
      });

      if (response.responseCode < 200 || response.responseCode >= 300) {
        return this.fallbackWithReason(form, `远程模型返回 HTTP ${response.responseCode}`);
      }

      const raw = response.result.toString();
      const content = this.parseOpenAIContent(raw);
      if (content.trim().length === 0) {
        return this.fallbackWithReason(form, '远程模型响应为空');
      }
      return content;
    } catch (error) {
      return this.fallbackWithReason(form, `${error}`);
    } finally {
      request.destroy();
    }
  }

  private canUseRemote(config: AiConfig): boolean {
    return config.endpoint.trim().length > 0 && config.apiKey.trim().length > 0 && config.model.trim().length > 0;
  }

  private fallbackWithReason(form: AgentForm, reason: string): string {
    return `AI 服务调用失败，已切换为端侧规则 Agent。\n失败原因：${reason}\n\n${formatReport(createFallbackReport(form))}`;
  }

  private parseOpenAIContent(raw: string): string {
    try {
      const parsed = JSON.parse(raw) as ChatCompletionResponse;
      if (parsed.choices && parsed.choices.length > 0) {
        const first = parsed.choices[0];
        if (first.message && first.message.content) {
          return String(first.message.content);
        }
        if (first.text) {
          return String(first.text);
        }
      }
      if (parsed.output_text) {
        return String(parsed.output_text);
      }
      if (parsed.content) {
        return String(parsed.content);
      }
      return raw;
    } catch (error) {
      return raw;
    }
  }
}
