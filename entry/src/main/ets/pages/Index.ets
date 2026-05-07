import promptAction from '@ohos.promptAction';
import { AgentForm, AiConfig } from '../model/AgentTypes';
import { AiAgentService } from '../services/AiAgentService';
import { createFallbackReport, formatReport } from '../model/PromptFactory';

@Entry
@Component
struct Index {
  @State painPoint: string = '开发者想做 OpenHarmony 北向应用加 AI，但不知道如何把业务痛点、北向能力、权限合规和 Token Plan 串成可评审方案。';
  @State scenario: string = '面向比赛申报、课堂展示、企业内部原型评审的 OpenHarmony AI 应用创意生成';
  @State deviceType: string = 'phone、tablet、2in1、wearable';
  @State aiMode: string = 'OpenAI-Compatible 云端模型 + 端侧规则 Agent 降级';
  @State tokenBudget: string = '单次生成 2500 tokens 以内，固定模板可缓存复用';
  @State endpoint: string = 'https://api.openai.com/v1/chat/completions';
  @State model: string = 'gpt-4o-mini';
  @State apiKey: string = '';
  @State loading: boolean = false;
  @State output: string = '';

  private service: AiAgentService = new AiAgentService();

  aboutToAppear(): void {
    if (this.output.length === 0) {
      const form: AgentForm = {
        painPoint: this.painPoint,
        scenario: this.scenario,
        deviceType: this.deviceType,
        aiMode: this.aiMode,
        tokenBudget: this.tokenBudget
      };
      this.output = formatReport(createFallbackReport(form));
    }
  }

  private async generatePlan(): Promise<void> {
    if (this.loading) {
      return;
    }

    this.loading = true;
    promptAction.showToast({ message: '正在生成 AI Agent 方案' });

    const form: AgentForm = {
      painPoint: this.painPoint,
      scenario: this.scenario,
      deviceType: this.deviceType,
      aiMode: this.aiMode,
      tokenBudget: this.tokenBudget
    };
    const config = new AiConfig(this.endpoint, this.apiKey, this.model);

    try {
      this.output = await this.service.generate(form, config);
      promptAction.showToast({ message: '方案已生成' });
    } catch (error) {
      this.output = `生成失败：${error}`;
      promptAction.showToast({ message: '生成失败' });
    } finally {
      this.loading = false;
    }
  }

  build() {
    Stack() {
      Scroll() {
        Column({ space: 16 }) {
          Column({ space: 8 }) {
            Text('OH-AI FlowPilot')
              .fontSize(28)
              .fontWeight(FontWeight.Bold)
              .fontColor('#111827')
            Text('OpenHarmony 北向 AI Agent 创意工坊')
              .fontSize(15)
              .fontColor('#4B5563')
            Text('输入痛点与设备场景，一键生成能力映射、权限风险、Token Plan 和评审材料。')
              .fontSize(14)
              .fontColor('#6B7280')
              .lineHeight(22)
          }
          .width('100%')
          .padding(20)
          .backgroundColor('#FFFFFF')
          .borderRadius(24)
          .shadow({ radius: 18, color: '#12000000', offsetX: 0, offsetY: 8 })

          Column({ space: 12 }) {
            Text('场景输入')
              .fontSize(20)
              .fontWeight(FontWeight.Bold)
              .fontColor('#111827')

            Text('核心痛点')
              .fontSize(13)
              .fontColor('#374151')
            TextArea({ placeholder: '请输入核心痛点', text: this.painPoint })
              .height(96)
              .fontSize(14)
              .backgroundColor('#F9FAFB')
              .borderRadius(14)
              .onChange((value: string) => {
                this.painPoint = value;
              })

            Text('应用场景')
              .fontSize(13)
              .fontColor('#374151')
            TextArea({ placeholder: '请输入应用场景', text: this.scenario })
              .height(78)
              .fontSize(14)
              .backgroundColor('#F9FAFB')
              .borderRadius(14)
              .onChange((value: string) => {
                this.scenario = value;
              })

            Text('设备形态')
              .fontSize(13)
              .fontColor('#374151')
            TextInput({ placeholder: 'phone、tablet、2in1、wearable', text: this.deviceType })
              .height(46)
              .fontSize(14)
              .backgroundColor('#F9FAFB')
              .borderRadius(14)
              .onChange((value: string) => {
                this.deviceType = value;
              })

            Text('AI 模式')
              .fontSize(13)
              .fontColor('#374151')
            TextInput({ placeholder: '云端模型 + 端侧规则 Agent', text: this.aiMode })
              .height(46)
              .fontSize(14)
              .backgroundColor('#F9FAFB')
              .borderRadius(14)
              .onChange((value: string) => {
                this.aiMode = value;
              })

            Text('Token Plan')
              .fontSize(13)
              .fontColor('#374151')
            TextInput({ placeholder: '单次生成 2500 tokens 以内', text: this.tokenBudget })
              .height(46)
              .fontSize(14)
              .backgroundColor('#F9FAFB')
              .borderRadius(14)
              .onChange((value: string) => {
                this.tokenBudget = value;
              })
          }
          .width('100%')
          .padding(18)
          .backgroundColor('#FFFFFF')
          .borderRadius(24)
          .shadow({ radius: 18, color: '#10000000', offsetX: 0, offsetY: 8 })

          Column({ space: 12 }) {
            Text('AI 接入配置')
              .fontSize(20)
              .fontWeight(FontWeight.Bold)
              .fontColor('#111827')
            Text('不填写 API Key 时会自动使用本地规则 Agent，适合无网演示。')
              .fontSize(13)
              .fontColor('#6B7280')
              .lineHeight(20)

            TextInput({ placeholder: 'OpenAI-Compatible endpoint', text: this.endpoint })
              .height(46)
              .fontSize(14)
              .backgroundColor('#F9FAFB')
              .borderRadius(14)
              .onChange((value: string) => {
                this.endpoint = value;
              })

            TextInput({ placeholder: '模型名称，例如 gpt-4o-mini', text: this.model })
              .height(46)
              .fontSize(14)
              .backgroundColor('#F9FAFB')
              .borderRadius(14)
              .onChange((value: string) => {
                this.model = value;
              })

            TextInput({ placeholder: 'API Key，仅保存在页面内存中', text: this.apiKey })
              .height(46)
              .fontSize(14)
              .backgroundColor('#F9FAFB')
              .borderRadius(14)
              .type(InputType.Password)
              .onChange((value: string) => {
                this.apiKey = value;
              })

            Button(this.loading ? '生成中...' : '生成 OpenHarmony AI Agent 方案')
              .width('100%')
              .height(52)
              .fontSize(16)
              .fontWeight(FontWeight.Bold)
              .fontColor('#FFFFFF')
              .backgroundColor(this.loading ? '#93C5FD' : '#276EF1')
              .borderRadius(16)
              .enabled(!this.loading)
              .onClick(() => {
                this.generatePlan();
              })
          }
          .width('100%')
          .padding(18)
          .backgroundColor('#FFFFFF')
          .borderRadius(24)
          .shadow({ radius: 18, color: '#10000000', offsetX: 0, offsetY: 8 })

          Column({ space: 12 }) {
            Row() {
              Text('生成结果')
                .fontSize(20)
                .fontWeight(FontWeight.Bold)
                .fontColor('#111827')
              Blank()
              Text(this.apiKey.trim().length > 0 ? '远程模型' : '本地 Agent')
                .fontSize(12)
                .fontColor('#276EF1')
                .padding({ left: 10, right: 10, top: 6, bottom: 6 })
                .backgroundColor('#EAF2FF')
                .borderRadius(20)
            }
            .width('100%')

            Text(this.output)
              .width('100%')
              .fontSize(14)
              .fontColor('#1F2937')
              .lineHeight(22)
              .padding(14)
              .backgroundColor('#F9FAFB')
              .borderRadius(16)
          }
          .width('100%')
          .padding(18)
          .backgroundColor('#FFFFFF')
          .borderRadius(24)
          .shadow({ radius: 18, color: '#10000000', offsetX: 0, offsetY: 8 })
        }
        .width('100%')
        .padding({ left: 16, right: 16, top: 18, bottom: 28 })
      }
      .width('100%')
      .height('100%')
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F6F8FF')
  }
}
