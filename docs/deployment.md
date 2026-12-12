# 部署环境与四框架详解

本文分两部分：先装好**通用前置环境**，再按需要选 **vLLM / SGLang / llama.cpp / Ollama** 之一。四种框架都按「安装 → 下载 → 启动 → 验证 → 排错」的顺序写。

---

## 0. 通用前置环境

### 0.1 系统与驱动（NVIDIA 路线）

```bash
# 确认驱动与 CUDA
nvidia-smi
# 输出里看 Driver Version（建议 550+）和 CUDA Version（建议 12.4+）
```

- 系统：Ubuntu 22.04 / 24.04（本文命令以 Ubuntu 为例）
- 驱动：`apt install nvidia-driver-550` 后**重启**；不要手动装 runfile 与 apt 混用
- 容器里跑：用 `nvidia-container-toolkit`，`docker run --gpus all`

### 0.2 Python 环境

```bash
# 建议 Python 3.10–3.12，用 uv 管理（比 pip 快且依赖更稳）
curl -LsSf https://astral.sh/uv/install.sh | sh
uv venv --python 3.11 ~/venvs/llm
source ~/venvs/llm/bin/activate

# 或 conda
# conda create -n llm python=3.11 -y && conda activate llm
```

> 不要用系统 Python 直接 `pip install`，vLLM/SGLang 会改坏系统依赖。

### 0.3 磁盘与模型目录

```bash
# 模型权重目录，留足空间：BF16 约「参数量 × 2 字节」，FP8/INT8 减半，INT4 再减半
mkdir -p ~/models
export HF_HOME=~/models/.hf
```

### 0.4 访问 HuggingFace

国内网络建议先设镜像：

```bash
export HF_ENDPOINT=https://hf-mirror.com
# 下载工具：新版叫 hf，旧版叫 huggingface-cli
pip install -U "huggingface_hub[cli]"
hf download Qwen/Qwen4-35B-A3B --local-dir ~/models/Qwen4-35B-A3B
```

需要登录的 gated 模型（如部分 Llama 版本）：`hf auth login` 后粘贴 token。用 `hf auth whoami` 验证。

---

## 1. vLLM

**适用**：7B 以上的服务端推理、批量 API、生产部署；对 MoE 和多卡支持最好。

### 1.1 安装

```bash
pip install -U vllm
# 若 CUDA 版本不匹配报错，指定对应 wheel：
# pip install vllm --extra-index-url https://download.pytorch.org/whl/cu124
python -c "import vllm; print(vllm.__version__)"
```

### 1.2 下载

```bash
hf download deepseek-ai/DeepSeek-V4-Flash --local-dir ~/models/DeepSeek-V4-Flash
```

### 1.3 启动

```bash
vllm serve ~/models/DeepSeek-V4-Flash \
  --served-model-name deepseek-v4-flash \
  --tensor-parallel-size 4 \
  --max-model-len 32768 \
  --gpu-memory-utilization 0.90 \
  --port 8000
```

关键参数：

| 参数 | 作用 | 建议 |
| --- | --- | --- |
| `--tensor-parallel-size` | 张量并行卡数 | 等于可见 GPU 数 |
| `--max-model-len` | 最大上下文 | 按实际需求开，别一上来开 1M |
| `--gpu-memory-utilization` | 显存占用比例 | 0.85–0.92，留余量 |
| `--quantization` | 量化加载 | `fp8` / `awq` / `gptq`，权重文件自带时自动识别 |
| `--enforce-eager` | 关闭 CUDA graph | 排错时用，会变慢 |

### 1.4 验证

```bash
curl http://localhost:8000/v1/models
curl http://localhost:8000/v1/chat/completions \
  -H "Content-Type: application/json" \
  -d '{"model":"deepseek-v4-flash","messages":[{"role":"user","content":"你好"}]}'
```

### 1.5 排错

| 现象 | 原因 | 处理 |
| --- | --- | --- |
| `CUDA out of memory` | 显存不够 | 降 `--max-model-len`、降 `--gpu-memory-utilization`、换量化版、加卡 |
| `no kernel image available` | vLLM 与驱动/CUDA 不匹配 | 按驱动版本重装对应 wheel |
| `does not support quantization` | 权重格式未被识别 | 显式加 `--quantization fp8` 或换对应框架 |
| 启动卡在 loading | 权重未下全/路径错 | 检查 `--local-dir` 结构与 safetensors 数量 |
| 新架构报 `unsupported` | 框架还没适配 | 看 vLLM release notes，或改用 SGLang / 自己打补丁 |

---

## 2. SGLang

**适用**：高吞吐、MoE、长上下文（1M）、需要 RadixAttention 前缀复用的场景。

### 2.1 安装

```bash
pip install -U "sglang[all]"
python -c "import sglang; print(sglang.__version__)"
```

### 2.2 启动

```bash
python -m sglang.launch_server \
  --model-path ~/models/Qwen3.5-397B-A17B \
  --tp 8 \
  --context-length 32768 \
  --mem-fraction-static 0.85 \
  --host 0.0.0.0 --port 30000
```

关键参数：

| 参数 | 作用 |
| --- | --- |
| `--tp` | 张量并行卡数 |
| `--context-length` | 最大上下文 |
| `--mem-fraction-static` | KV cache 显存占比 |
| `--quantization` | 量化格式 |
| `--reasoning-parser` | 推理模型解析思考内容 |

### 2.3 验证

```bash
curl http://localhost:30000/v1/models
curl http://localhost:30000/v1/chat/completions \
  -H "Content-Type: application/json" \
  -d '{"model":"default","messages":[{"role":"user","content":"你好"}]}'
```

### 2.4 排错

- 多卡 `--tp` 必须整除注意力头数，报 `num_heads not divisible` 时改 `--tp`
- 1M 上下文先确认 `--context-length` 与显存匹配，KV cache 可能比权重还大
- `--mem-fraction-static` 太高会 OOM，先 0.8 起调
- 新架构同样等 release 适配

---

## 3. llama.cpp

**适用**：CPU、核显、单张消费卡、端侧；GGUF 量化模型；不追求极限吞吐。

### 3.1 编译

```bash
git clone https://github.com/ggml-org/llama.cpp
cd llama.cpp
cmake -B build -DGGML_CUDA=ON          # 纯 CPU 去掉 -DGGML_CUDA
cmake --build build -j
```

### 3.2 下载 GGUF

```bash
# 优先用官方或可信量化仓；文件名以仓库页为准
hf download Qwen/Qwen3.8-27B-GGUF Qwen3.8-27B-Q4_K_M.gguf --local-dir ~/models
# 没有官方 GGUF 时，搜社区量化版（如 bartowski / unsloth）
```

### 3.3 启动

```bash
./build/bin/llama-server \
  -m ~/models/Qwen3.8-27B-Q4_K_M.gguf \
  -c 32768 \
  -ngl 99 \
  --host 0.0.0.0 --port 8080
```

| 参数 | 作用 |
| --- | --- |
| `-c` | 上下文长度 |
| `-ngl` | 放到 GPU 的层数，99=全放 |
| `--threads` | CPU 线程数 |
| `--flash-attn` | 开启 FlashAttention（支持时） |

### 3.4 验证

```bash
curl http://localhost:8080/v1/models
curl http://localhost:8080/v1/chat/completions \
  -H "Content-Type: application/json" \
  -d '{"model":"local","messages":[{"role":"user","content":"你好"}]}'
```

### 3.5 量化

```bash
# BF16/FP16 原权重转 GGUF 后再量化
python convert_hf_to_gguf.py ~/models/Qwen3.8-27B --outfile model-f16.gguf
./build/bin/llama-quantize model-f16.gguf model-Q4_K_M.gguf Q4_K_M
```

常用量化：`Q4_K_M`（均衡首选）、`Q5_K_M`（质量更好）、`Q8_0`（接近原版、体积大）。

### 3.6 排错

- `unknown model architecture`：llama.cpp 版本旧，升级后重试
- 显存不足：降 `-ngl`、降 `-c`、换更低量化
- 输出乱码：检查 tokenizer、chat template 是否匹配
- 速度慢：确认 `-ngl` 生效、开启 `--flash-attn`

---

## 4. Ollama

**适用**：个人/小团队，最省事；自动管理 GGUF 权重。

### 4.1 安装

```bash
curl -fsSL https://ollama.com/install.sh | sh
ollama --version
systemctl status ollama      # 确认服务在跑
```

### 4.2 拉取与运行

```bash
ollama pull qwen3.8:27b        # 名字以 ollama.com/library 为准
ollama run qwen3.8:27b
ollama list
```

### 4.3 导入自定义 GGUF

```bash
# Modelfile
cat > Modelfile <<'EOF'
FROM ./Qwen3.8-27B-Q4_K_M.gguf
PARAMETER num_ctx 32768
PARAMETER temperature 0.7
EOF
ollama create qwen3.8-local -f Modelfile
ollama run qwen3.8-local
```

### 4.4 API 验证

```bash
curl http://localhost:11434/api/tags
curl http://localhost:11434/api/chat \
  -d '{"model":"qwen3.8-local","messages":[{"role":"user","content":"你好"}],"stream":false}'
```

### 4.5 排错

- `connection refused`：`systemctl restart ollama`；远程访问设 `OLLAMA_HOST=0.0.0.0:11434`（注意安全）
- 模型不存在：先用 `ollama pull`，名字照抄 library 页
- 显存不足：Ollama 会自动分层到 CPU，会变慢；优先换小量化

---

## 5. 通用排错速查

| 现象 | 优先检查 |
| --- | --- |
| 下载中断 | 设 `HF_ENDPOINT=https://hf-mirror.com`，或用 `hf download --resume-download` |
| 权重目录结构不对 | 目录里应有 `config.json`、`*.safetensors`、`tokenizer*` |
| 多卡没生效 | 确认 `CUDA_VISIBLE_DEVICES`、TP/`-ngl` 设置 |
| 上下文中途截断 | `--max-model-len` / `-c` 小于实际输入 |
| 回答是乱码/串话 | chat template 不匹配，查模型卡里的 `chat_template` |
| 新模型全家桶不支持 | 查框架 release notes；等几天通常就适配了 |
| 量化后质量掉太多 | 换 Q5/Q6 或回 BF16 验证是不是量化问题 |

---

## 6. 选型建议

- 有 GPU、要 API 服务：**vLLM**（稳）或 **SGLang**（快，MoE/长上下文更好）
- 单卡/消费卡/端侧：**llama.cpp**（可控）或 **Ollama**（省事）
- 只是试用：**Ollama** 最快出结果
- 生产多租户：vLLM + 前置网关（鉴权、限流、计费）

> 以上命令为通用模板，具体模型可能有额外依赖（多模态需要视觉编码器、扩散模型需要专用栈），以模型卡与框架官方文档为准。
