# 开源大模型本地部署手册

> 47 个可本地部署的开放权重模型 · 下载与启动命令 · vLLM / SGLang / llama.cpp / Ollama 四框架详解
>
> **本仓库不收录模型权重**（单模型动辄数百 GB 到数 TB，GitHub 放不下）。这里只放清单、部署流程和脚本，权重从 HuggingFace 下载。

## 快速开始

```bash
# 1. 克隆本仓库
git clone https://github.com/G20020320/llm-local-deploy.git
cd llm-local-deploy

# 2. 按显卡/环境选框架，见 docs/deployment.md
# 3. 用脚本下载并启动，见 docs/models.md
bash scripts/download.sh Qwen/Qwen4-35B-A3B ./models
bash scripts/serve.sh Qwen/Qwen4-35B-A3B vllm ./models 8000
```

## 目录

| 文件 | 内容 |
| --- | --- |
| `docs/deployment.md` | 四框架（vLLM / SGLang / llama.cpp / Ollama）从环境到排错的完整流程 |
| `docs/models.md` | 47 个模型逐条：HF 地址、下载命令、启动命令、量化建议 |
| `docs/licenses.md` | 许可分档与商用注意事项 |
| `scripts/download.sh` | 参数化下载脚本（huggingface-cli） |
| `scripts/serve.sh` | 参数化启动脚本（按框架拉起服务） |

## 47 个模型清单

> 参数列格式为「总参数 / 单 token 激活参数」。
> **核对状态（2026-12-12）**：HF 仓库 ID 已通过 `hf-mirror.com/api/models` 逐条验证；已修正 Gemma 大写、`tencent/Hy4-flash`、ERNIE `-PT` 后缀、K2 Think 归 `IFM/` 等。
> 唯一例外：**MiniMax-M4 官方 HF 暂未找到权重**（`MiniMaxAI` 组织目前只有 M3 / M3.1-Flash / M2.7）。

### 国内（31 个）

| 厂商 | 模型 | 参数（总/激活） | 许可 | 推荐框架 |
| --- | --- | --- | --- | --- |
| DeepSeek | V4-Pro | 1.6T / 49B | MIT | vLLM / SGLang |
| DeepSeek | V4-Flash | 284B / 13B | MIT | vLLM / SGLang |
| DeepSeek | V4.1-Flash | 552B / 8B-16B | MIT | vLLM / SGLang |
| 智谱 | GLM-5.2 | 753B / 40B | MIT | vLLM / SGLang |
| 智谱 | GLM-5.1 | 754B / — | MIT | vLLM / SGLang |
| 智谱 | GLM-5.3-Flash | 320B / 18B | MIT | vLLM / SGLang |
| 智谱 | GLM-OCR | 1.3B | MIT | vLLM / llama.cpp |
| 阿里 | Qwen4-35B-A3B | 35B / 3B | Apache 2.0 | vLLM / llama.cpp |
| 阿里 | Qwen3.8-27B | 27B 稠密 | Apache 2.0 | vLLM / llama.cpp |
| 阿里 | Qwen3.8-Flash-Next | 未公开 | 社区许可 | vLLM |
| 阿里 | Qwen3.6-35B-A3B | 36B / 3B | Apache 2.0 | vLLM / llama.cpp |
| 阿里 | Qwen3.5-397B-A17B | 403B / 17B | Apache 2.0 | vLLM / SGLang |
| 阿里 | Qwen3.5-27B | 27.8B 稠密 | Apache 2.0 | vLLM / llama.cpp |
| 月之暗面 | Kimi-K2.5 | 1T / 32B | 修改版 MIT | vLLM / SGLang |
| 月之暗面 | Kimi-K2.6 | 1T / 32B | 修改版 MIT | vLLM / SGLang |
| 月之暗面 | Kimi-K2.7-Code | 1T / 32B | 修改版 MIT | vLLM / SGLang |
| 月之暗面 | Kimi-K3 | 2.8T / 未公开 | Kimi K3 License | vLLM / SGLang |
| MiniMax | M3 | 428B / 23B | 社区许可 | vLLM / SGLang |
| MiniMax | M4 ⚠️ | 2.74T / 66B | 社区许可 | 官方 HF 暂无权重 |
| 美团 | LongCat-2.0 | 1.6T / 48B | MIT | vLLM / SGLang |
| 美团 | LongCat-2.5 | 1.6T / 48B | MIT | vLLM / SGLang |
| 美团 | LongCat-Next | 74B Any-to-Any | 待核对 | vLLM |
| 腾讯 | Hy4 | 770B / 49B | Apache 2.0 | vLLM / SGLang |
| 腾讯 | Hy4 flash | 2200B / 120B | Apache 2.0 | vLLM / SGLang |
| 腾讯 | Hy3 | 295B / 21B | Apache 2.0 | vLLM / SGLang |
| 腾讯 | Hy-MT2-30B-A3B | 30B / 3B | 待核对 | vLLM / llama.cpp |
| 腾讯 | HunyuanOCR | 1.1B | 自定义 | vLLM / llama.cpp |
| 百度 | ERNIE-4.5-300B-A47B | 300B / 47B | Apache 2.0 | vLLM / SGLang |
| 百度 | ERNIE-4.5-VL-28B-A3B | 29B / 3B | Apache 2.0 | vLLM |
| 百度 | Unlimited-OCR | 3.3B | MIT | vLLM / llama.cpp |
| 小米 | MiMo-V2.5-Pro | 1.0T / 42B | 待核对 | vLLM / SGLang |

### 国际（16 个）

| 厂商 | 模型 | 参数（总/激活） | 许可 | 推荐框架 |
| --- | --- | --- | --- | --- |
| Google | Gemma 4 31B | 31B | Apache 2.0 | llama.cpp / Ollama / vLLM |
| Google | Gemma 4 12B | 12B | Apache 2.0 | llama.cpp / Ollama |
| Google | Gemma 4 E4B | ~4B | Apache 2.0 | llama.cpp / Ollama |
| Google | Gemma 4 E2B | ~2B | Apache 2.0 | llama.cpp / Ollama |
| Google | Gemma 4 26B-A4B | 26B / 4B | Apache 2.0 | vLLM / llama.cpp |
| Google | DiffusionGemma | 26B / 4B 扩散 | 待核对 | 专用推理栈 |
| OpenAI | gpt-oss-120b | 117B / 5.1B | Apache 2.0 | vLLM / llama.cpp / Ollama |
| OpenAI | gpt-oss-20b | ~21B | Apache 2.0 | llama.cpp / Ollama / vLLM |
| Mistral | Mistral-Medium-3.5 | 128B | 待核对 | vLLM |
| Mistral | Mistral-Small-4 | 119B | 待核对 | vLLM |
| Mistral | Ministral-3-8B | 8B | Apache 2.0 | llama.cpp / Ollama |
| Mistral | Devstral-2 | 123B 稠密 | 自有许可 | vLLM |
| Mistral | Leanstral-1.5 | 119B / 6B | 待核对 | vLLM |
| Microsoft | Phi-4-reasoning-vision-15B | 15B | MIT | vLLM / llama.cpp |
| NVIDIA | Nemotron Labs 30B / 75B | 30B / 75B | 待核对 | vLLM |
| MBZUAI | K2 Think V2（IFM 组织） | 70B | 待核对 | vLLM / SGLang |

## 环境要求（摘要）

- Linux + NVIDIA 驱动 550+，CUDA 12.4+（vLLM/SGLang 路线）
- Python 3.10–3.12，建议用 uv 或 conda 隔离
- 磁盘：留出「参数 × 2 字节」以上的空间，量化版可减半
- 完整前置安装见 `docs/deployment.md`

## 许可提醒

- MIT / Apache 2.0 可自由商用；标注「社区许可 / 修改版 MIT / 自有许可」的**商用前必须逐条读原文**
- 本仓库只列清单与命令，不构成法律意见；具体以对应版本的 LICENSE 文件为准

## 注意事项

- 模型迭代极快，参数与版本可能已更新；以官方模型卡为准
- 权重体积大，建议先下载量化版验证效果
- MiniMax-M4 的权重发布状态请以官方为准，本仓库发出时未在 HF 找到
