# 47 个模型逐条部署命令

> 通用约定
> - 路径统一用 `~/models/<模型名>`，按你的实际目录改。
> - 下载统一用新版 `hf` CLI（旧版 `huggingface-cli download` 等价），国内先设 `HF_ENDPOINT=https://hf-mirror.com`。
> - 启动默认给 **vLLM** 版本；要用 llama.cpp / Ollama 的，看 `docs/deployment.md` 对应章节换命令。
> - `--tensor-parallel-size` / `--tp` 按你的卡数改，本文写的是常见参考值。

## 核对状态（2026-12-12，HF API 实测）

- ✅ 已通过 `hf-mirror.com/api/models/<id>` 验证存在：本文件多数条目
- ⚠️ **MiniMax-M4**：官方 `MiniMaxAI` 组织当前只有 M3 / M3.1-Flash / M2.7，未找到 M4 权重，以官方发布为准
- 其余 ID 写错过的已按重定向/搜索修正：Gemma 用大写 `31B`、腾讯是 `Hy4-flash`、ERNIE 用 `-PT` 后缀、K2 Think 在 `IFM/` 组织下

---

## 一、国内（31 个）

### DeepSeek（MIT 许可）

**DeepSeek-V4-Pro**
- HF：`deepseek-ai/DeepSeek-V4-Pro`
- 下载：`hf download deepseek-ai/DeepSeek-V4-Pro --local-dir ~/models/DeepSeek-V4-Pro`
- 启动：`vllm serve ~/models/DeepSeek-V4-Pro --tensor-parallel-size 8 --max-model-len 32768 --port 8000`
- 备注：1.6T 总参 / 49B 激活，官方 FP8 权重；1M 上下文对 KV cache 要求很高。

**DeepSeek-V4-Flash**
- HF：`deepseek-ai/DeepSeek-V4-Flash`
- 下载：`hf download deepseek-ai/DeepSeek-V4-Flash --local-dir ~/models/DeepSeek-V4-Flash`
- 启动：`vllm serve ~/models/DeepSeek-V4-Flash --tensor-parallel-size 4 --max-model-len 32768 --port 8000`
- 备注：284B / 13B，性价比档；量化版更适合个人。

**DeepSeek-V4.1-Flash**
- HF：`deepseek-ai/DeepSeek-V4.1-Flash`
- 下载：`hf download deepseek-ai/DeepSeek-V4.1-Flash --local-dir ~/models/DeepSeek-V4.1-Flash`
- 启动：`vllm serve ~/models/DeepSeek-V4.1-Flash --tensor-parallel-size 4 --max-model-len 32768 --port 8000`
- 备注：552B 骨干，预填充与解码激活不同，看官方卡。

### 智谱 GLM（MIT / 自定义）

**GLM-5.2**
- HF：`zai-org/GLM-5.2`
- 下载：`hf download zai-org/GLM-5.2 --local-dir ~/models/GLM-5.2`
- 启动：`vllm serve ~/models/GLM-5.2 --tensor-parallel-size 8 --max-model-len 32768 --port 8000`
- 备注：753B / 40B，MIT；开源智能指数第一梯队。

**GLM-5.1**
- HF：`zai-org/GLM-5.1`
- 下载：`hf download zai-org/GLM-5.1 --local-dir ~/models/GLM-5.1`
- 启动：`vllm serve ~/models/GLM-5.1 --tensor-parallel-size 8 --max-model-len 32768 --port 8000`
- 备注：754B MoE。

**GLM-5.3-Flash**
- HF：`zai-org/GLM-5.3-Flash`
- 下载：`hf download zai-org/GLM-5.3-Flash --local-dir ~/models/GLM-5.3-Flash`
- 启动：`vllm serve ~/models/GLM-5.3-Flash --tensor-parallel-size 4 --max-model-len 32768 --port 8000`
- 备注：320B / 18B，MIT；原生多模态，偏编程/Agent。

**GLM-OCR**
- HF：`zai-org/GLM-OCR`
- 下载：`hf download zai-org/GLM-OCR --local-dir ~/models/GLM-OCR`
- 启动：`vllm serve ~/models/GLM-OCR --port 8000`
- 备注：1.3B 小模型，OCR 专用；也可用 llama.cpp 的 GGUF 版。

### 阿里 Qwen（Apache 2.0 / 社区许可）

**Qwen4-35B-A3B**
- HF：`Qwen/Qwen4-35B-A3B`
- 下载：`hf download Qwen/Qwen4-35B-A3B --local-dir ~/models/Qwen4-35B-A3B`
- 启动：`vllm serve ~/models/Qwen4-35B-A3B --tensor-parallel-size 1 --max-model-len 32768 --port 8000`
- 备注：35B / 3B MoE，Apache 2.0；单卡友好、支持多模态与 1M 上下文。

**Qwen3.8-27B**
- HF：`Qwen/Qwen3.8-27B`
- 下载：`hf download Qwen/Qwen3.8-27B --local-dir ~/models/Qwen3.8-27B`
- 启动：`vllm serve ~/models/Qwen3.8-27B --max-model-len 32768 --port 8000`
- 备注：27B 稠密，Apache 2.0；llama.cpp GGUF 版单卡/端侧都能跑。

**Qwen3.8-Flash-Next**
- HF：`Qwen/Qwen3.8-Flash-Next`
- 下载：`hf download Qwen/Qwen3.8-Flash-Next --local-dir ~/models/Qwen3.8-Flash-Next`
- 启动：`vllm serve ~/models/Qwen3.8-Flash-Next --tensor-parallel-size 4 --max-model-len 32768 --port 8000`
- 备注：Qwen Community License，商用 MaaS 先读条款。

**Qwen3.6-35B-A3B**
- HF：`Qwen/Qwen3.6-35B-A3B`
- 下载：`hf download Qwen/Qwen3.6-35B-A3B --local-dir ~/models/Qwen3.6-35B-A3B`
- 启动：`vllm serve ~/models/Qwen3.6-35B-A3B --max-model-len 32768 --port 8000`
- 备注：36B / 3B，下载量最高的开源单模型之一；本地部署首选。

**Qwen3.5-397B-A17B**
- HF：`Qwen/Qwen3.5-397B-A17B`
- 下载：`hf download Qwen/Qwen3.5-397B-A17B --local-dir ~/models/Qwen3.5-397B-A17B`
- 启动：`vllm serve ~/models/Qwen3.5-397B-A17B --tensor-parallel-size 8 --max-model-len 32768 --port 8000`
- 备注：403B / 17B。

**Qwen3.5-27B**
- HF：`Qwen/Qwen3.5-27B`
- 下载：`hf download Qwen/Qwen3.5-27B --local-dir ~/models/Qwen3.5-27B`
- 启动：`vllm serve ~/models/Qwen3.5-27B --max-model-len 32768 --port 8000`
- 备注：27.8B 稠密。

### 月之暗面 Kimi（修改版 MIT / Kimi K3 License）

**Kimi-K2.5**
- HF：`moonshotai/Kimi-K2.5`
- 下载：`hf download moonshotai/Kimi-K2.5 --local-dir ~/models/Kimi-K2.5`
- 启动：`vllm serve ~/models/Kimi-K2.5 --tensor-parallel-size 8 --max-model-len 16384 --port 8000`
- 备注：1T / 32B，256k 上下文；license:other，商用先读原文。

**Kimi-K2.6**
- HF：`moonshotai/Kimi-K2.6`
- 下载：`hf download moonshotai/Kimi-K2.6 --local-dir ~/models/Kimi-K2.6`
- 启动：`vllm serve ~/models/Kimi-K2.6 --tensor-parallel-size 8 --max-model-len 16384 --port 8000`
- 备注：1T / 32B。

**Kimi-K2.7-Code**
- HF：`moonshotai/Kimi-K2.7-Code`
- 下载：`hf download moonshotai/Kimi-K2.7-Code --local-dir ~/models/Kimi-K2.7-Code`
- 启动：`vllm serve ~/models/Kimi-K2.7-Code --tensor-parallel-size 8 --max-model-len 16384 --port 8000`
- 备注：1T / 32B，带视觉编码器，可看 UI 截图写代码。

**Kimi-K3**
- HF：`moonshotai/Kimi-K3`
- 下载：`hf download moonshotai/Kimi-K3 --local-dir ~/models/Kimi-K3`
- 启动：`vllm serve ~/models/Kimi-K3 --tensor-parallel-size 8 --max-model-len 32768 --port 8000`
- 备注：2.8T 总参，原生多模态 Agent；Kimi K3 License 有 MaaS 附加条件。

### MiniMax（MiniMax Community License）

**MiniMax-M3**
- HF：`MiniMaxAI/MiniMax-M3`
- 下载：`hf download MiniMaxAI/MiniMax-M3 --local-dir ~/models/MiniMax-M3`
- 启动：`vllm serve ~/models/MiniMax-M3 --tensor-parallel-size 8 --max-model-len 32768 --port 8000`
- 备注：428B / 23B，原生多模态；有署名/通知/商业授权要求。

**MiniMax-M4** ⚠️
- HF：**未找到官方权重**。`MiniMaxAI` 组织当前只有 M3 / M3.1-Flash / M2.7，没有 M4
- 处理：等官方上传后再补；先可用 `MiniMaxAI/MiniMax-M3.1-Flash` 或 M3
- 备注：2.74T / 66B，12-03 发布，开源状态以官方为准

### 美团 LongCat（MIT）

**LongCat-2.0**
- HF：`meituan-longcat/LongCat-2.0`
- 下载：`hf download meituan-longcat/LongCat-2.0 --local-dir ~/models/LongCat-2.0`
- 启动：`vllm serve ~/models/LongCat-2.0 --tensor-parallel-size 8 --max-model-len 32768 --port 8000`
- 备注：1.6T / 48B，MIT。

**LongCat-2.5**
- HF：`meituan-longcat/LongCat-2.5`
- 下载：`hf download meituan-longcat/LongCat-2.5 --local-dir ~/models/LongCat-2.5`
- 启动：`vllm serve ~/models/LongCat-2.5 --tensor-parallel-size 8 --max-model-len 32768 --port 8000`
- 备注：1.6T / 48B，1M 上下文，面向长程 Agent；另有 `LongCat-2.5-W4A4` 量化版。

**LongCat-Next**
- HF：`meituan-longcat/LongCat-Next`
- 下载：`hf download meituan-longcat/LongCat-Next --local-dir ~/models/LongCat-Next`
- 启动：`vllm serve ~/models/LongCat-Next --max-model-len 16384 --port 8000`
- 备注：74B Any-to-Any。

### 腾讯混元（Apache 2.0 / 自定义）

**Hy4**
- HF：`tencent/Hy4`
- 下载：`hf download tencent/Hy4 --local-dir ~/models/Hy4`
- 启动：`vllm serve ~/models/Hy4 --tensor-parallel-size 8 --max-model-len 32768 --port 8000`
- 备注：770B / 49B，1M 上下文，Apache 2.0。

**Hy4 Flash**
- HF：`tencent/Hy4-flash`（注意小写 f）
- 下载：`hf download tencent/Hy4-flash --local-dir ~/models/Hy4-flash`
- 启动：`vllm serve ~/models/Hy4-flash --tensor-parallel-size 4 --max-model-len 32768 --port 8000`
- 备注：约 2200 亿总参 / 120 亿激活，含 Engram 参数。

**Hy3**
- HF：`tencent/Hy3`
- 下载：`hf download tencent/Hy3 --local-dir ~/models/Hy3`
- 启动：`vllm serve ~/models/Hy3 --tensor-parallel-size 4 --max-model-len 32768 --port 8000`
- 备注：295B / 21B，Apache 2.0。

**Hy-MT2-30B-A3B**
- HF：`tencent/Hy-MT2-30B-A3B`
- 下载：`hf download tencent/Hy-MT2-30B-A3B --local-dir ~/models/Hy-MT2-30B-A3B`
- 启动：`vllm serve ~/models/Hy-MT2-30B-A3B --max-model-len 16384 --port 8000`
- 备注：30B / 3B，翻译专用。

**HunyuanOCR**
- HF：`tencent/HunyuanOCR`
- 下载：`hf download tencent/HunyuanOCR --local-dir ~/models/HunyuanOCR`
- 启动：`vllm serve ~/models/HunyuanOCR --port 8000`
- 备注：1.1B，自定义许可。

### 百度 ERNIE（Apache 2.0 / MIT）

**ERNIE-4.5-300B-A47B**
- HF：`baidu/ERNIE-4.5-300B-A47B-PT`（`-PT` 是可直接加载的权重；另有 `-Paddle` 版）
- 下载：`hf download baidu/ERNIE-4.5-300B-A47B-PT --local-dir ~/models/ERNIE-4.5-300B-A47B`
- 启动：`vllm serve ~/models/ERNIE-4.5-300B-A47B --tensor-parallel-size 8 --max-model-len 32768 --port 8000`
- 备注：300B / 47B，Apache 2.0。

**ERNIE-4.5-VL-28B-A3B**
- HF：`baidu/ERNIE-4.5-VL-28B-A3B-PT`（另有 `-Paddle` 版）
- 下载：`hf download baidu/ERNIE-4.5-VL-28B-A3B-PT --local-dir ~/models/ERNIE-4.5-VL-28B-A3B`
- 启动：`vllm serve ~/models/ERNIE-4.5-VL-28B-A3B --max-model-len 16384 --port 8000`
- 备注：29B / 3B，多模态。

**Unlimited-OCR**
- HF：`baidu/Unlimited-OCR`（另有 `Unlimited-OCR-2`）
- 下载：`hf download baidu/Unlimited-OCR --local-dir ~/models/Unlimited-OCR`
- 启动：`vllm serve ~/models/Unlimited-OCR --port 8000`
- 备注：3.3B，MIT，文档解析专用。

### 小米

**MiMo-V2.5-Pro**
- HF：`XiaomiMiMo/MiMo-V2.5-Pro`
- 下载：`hf download XiaomiMiMo/MiMo-V2.5-Pro --local-dir ~/models/MiMo-V2.5-Pro`
- 启动：`vllm serve ~/models/MiMo-V2.5-Pro --tensor-parallel-size 8 --max-model-len 32768 --port 8000`
- 备注：1.0T / 42B；许可待核对。

---

## 二、国际（16 个）

### Google Gemma（Apache 2.0）

**Gemma 4 31B**
- HF：`google/gemma-4-31B-it`（大写 B）
- 下载：`hf download google/gemma-4-31B-it --local-dir ~/models/gemma-4-31B-it`
- 启动：`vllm serve ~/models/gemma-4-31B-it --max-model-len 32768 --port 8000`
- 备注：31B，图文输入；单卡量化可跑。

**Gemma 4 12B**
- HF：`google/gemma-4-12B-it`
- 下载：`hf download google/gemma-4-12B-it --local-dir ~/models/gemma-4-12B-it`
- 启动：`llama-server -m ~/models/gemma-4-12B-it/Q4_K_M.gguf -c 16384 -ngl 99 --port 8080`
- 备注：支持音频输入；端侧友好。

**Gemma 4 E4B**
- HF：`google/gemma-4-E4B-it`
- 下载：`hf download google/gemma-4-E4B-it --local-dir ~/models/gemma-4-E4B-it`
- 启动：`ollama run gemma4:e4b`
- 备注：约 4B，端侧/笔记本。

**Gemma 4 E2B**
- HF：`google/gemma-4-E2B-it`
- 下载：`hf download google/gemma-4-E2B-it --local-dir ~/models/gemma-4-E2B-it`
- 启动：`ollama run gemma4:e2b`
- 备注：约 2B，手机/边缘设备。

**Gemma 4 26B-A4B**
- HF：`google/gemma-4-26B-A4B-it`
- 下载：`hf download google/gemma-4-26B-A4B-it --local-dir ~/models/gemma-4-26B-A4B-it`
- 启动：`vllm serve ~/models/gemma-4-26B-A4B-it --max-model-len 32768 --port 8000`
- 备注：26B / 4B MoE。

**DiffusionGemma**
- HF：`google/diffusiongemma-26B-A4B-it`（注意全小写前缀）
- 下载：`hf download google/diffusiongemma-26B-A4B-it --local-dir ~/models/diffusiongemma`
- 启动：扩散语言模型需要专用推理栈，通用框架不一定支持
- 备注：尝鲜向；社区有 GGUF（unsloth 等），不建议新手上手。

### OpenAI gpt-oss（Apache 2.0）

**gpt-oss-120b**
- HF：`openai/gpt-oss-120b`
- 下载：`hf download openai/gpt-oss-120b --local-dir ~/models/gpt-oss-120b`
- 启动：`vllm serve ~/models/gpt-oss-120b --max-model-len 32768 --port 8000`
- 备注：117B / 5.1B，MXFP4 权重单张 80G 可跑；Ollama 也支持。

**gpt-oss-20b**
- HF：`openai/gpt-oss-20b`
- 下载：`hf download openai/gpt-oss-20b --local-dir ~/models/gpt-oss-20b`
- 启动：`ollama run gpt-oss:20b`
- 备注：约 21B；16GB 显存/统一内存起。

### Mistral（Apache 2.0 / 自有许可）

**Mistral-Medium-3.5**
- HF：`mistralai/Mistral-Medium-3.5-128B`
- 下载：`hf download mistralai/Mistral-Medium-3.5-128B --local-dir ~/models/Mistral-Medium-3.5`
- 启动：`vllm serve ~/models/Mistral-Medium-3.5 --tensor-parallel-size 4 --max-model-len 32768 --port 8000`
- 备注：128B，256k 上下文。

**Mistral-Small-4**
- HF：`mistralai/Mistral-Small-4-119B-2603`
- 下载：`hf download mistralai/Mistral-Small-4-119B-2603 --local-dir ~/models/Mistral-Small-4`
- 启动：`vllm serve ~/models/Mistral-Small-4 --max-model-len 32768 --port 8000`
- 备注：119B，图文、函数调用。

**Ministral-3-8B**
- HF：`mistralai/Ministral-3-8B-Instruct-2512`（另有 3B / 14B）
- 下载：`hf download mistralai/Ministral-3-8B-Instruct-2512 --local-dir ~/models/Ministral-3-8B`
- 启动：`ollama run ministral3:8b`（以 library 页为准）
- 备注：8B，Apache 2.0，端侧；有 GGUF 官方版。

**Devstral-2**
- HF：`mistralai/Devstral-2-123B-Instruct-2512`（小尺寸另有 `Devstral-Small-2-24B-Instruct-2512`）
- 下载：`hf download mistralai/Devstral-2-123B-Instruct-2512 --local-dir ~/models/Devstral-2`
- 启动：`vllm serve ~/models/Devstral-2 --tensor-parallel-size 4 --max-model-len 32768 --port 8000`
- 备注：123B 稠密，代码专用，Mistral 自有许可。

**Leanstral-1.5-119B-A6B**
- HF：`mistralai/Leanstral-1.5-119B-A6B`
- 下载：`hf download mistralai/Leanstral-1.5-119B-A6B --local-dir ~/models/Leanstral-1.5`
- 启动：`vllm serve ~/models/Leanstral-1.5 --tensor-parallel-size 4 --max-model-len 32768 --port 8000`
- 备注：119B / 6B MoE，Lean 形式化。

### Microsoft Phi（MIT）

**Phi-4-reasoning-vision-15B**
- HF：`microsoft/Phi-4-reasoning-vision-15B`
- 下载：`hf download microsoft/Phi-4-reasoning-vision-15B --local-dir ~/models/Phi-4-vision`
- 启动：`vllm serve ~/models/Phi-4-vision --max-model-len 16384 --port 8000`
- 备注：15B，MIT，端侧/小卡。

### NVIDIA

**Nemotron Labs 小模型**
- HF：`nvidia/NVIDIA-Nemotron-Labs-3-Elastic-30B-A3B-BF16`（75B 档：`nvidia/NVIDIA-Nemotron-Labs-3-Puzzle-75B-A9B-BF16`）
- 下载：`hf download nvidia/NVIDIA-Nemotron-Labs-3-Elastic-30B-A3B-BF16 --local-dir ~/models/Nemotron-Labs-30B`
- 启动：`vllm serve ~/models/Nemotron-Labs-30B --max-model-len 16384 --port 8000`
- 备注：Nemotron 3 Ultra 权重未公开，不在本清单。

### K2 Think

**K2 Think V2**
- HF：`IFM/K2-Think-V2`（MBZUAI 团队的模型发布在 IFM 组织下，`mbzuai/` 下没有）
- 下载：`hf download IFM/K2-Think-V2 --local-dir ~/models/K2-Think-V2`
- 启动：`vllm serve ~/models/K2-Think-V2 --max-model-len 16384 --port 8000`
- 备注：70B 推理模型，许可待核对。

---

## 三、下载与启动的通用技巧

1. **先小后大**：先下量化版验证效果，再决定要不要拉全量。
2. **下载支持断点**：`hf download --resume-download`（或反复重跑会自动续传）。
3. **权重目录自检**：启动前确认有 `config.json`、`*.safetensors`、`tokenizer.json`。
4. **多卡**：`CUDA_VISIBLE_DEVICES=0,1,2,3` 配合 `--tensor-parallel-size 4`。
5. **上下文别贪大**：先 32k 跑通，再按显存往上加。
6. **服务化**：vLLM/SGLang 自带 OpenAI 兼容接口，前面接 nginx/网关即可。
