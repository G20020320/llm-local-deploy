# 许可分档与商用注意

开放权重 ≠ 没有许可。每个模型发布时都带 LICENSE，差别只在宽严。**商用前必须打开对应版本的 LICENSE 原文核对**，本文只做粗分。

## 三档速查

| 档位 | 典型许可 | 能做什么 | 要注意 |
| --- | --- | --- | --- |
| 宽松（OSI 兼容） | MIT、Apache 2.0 | 商用、修改、闭源分发 | 保留版权声明；Apache 另有专利授权条款 |
| 有条件 | 社区许可（Community License）、修改版 MIT | 通常可商用 | 可能含月活阈值、署名、通知、再分发限制、MaaS 附加条件 |
| 受限 | 需申请、权重不公开 | 仅授权后可用 | 不能算开放权重 |

## 本仓库 47 个模型的许可归属

### MIT（最省心）

DeepSeek 全系、GLM-5.2 / 5.1 / 5.3-Flash / GLM-OCR、LongCat 全系、Unlimited-OCR、Phi-4-reasoning-vision-15B

### Apache 2.0（宽松，含专利授权）

Qwen 主系（Qwen4、Qwen3.8-27B、Qwen3.6、Qwen3.5）、腾讯 Hy4 / Hy4 flash / Hy3、百度 ERNIE-4.5 系、Google Gemma 4、OpenAI gpt-oss、Mistral Ministral-3

### 有条件（逐条读原文）

| 模型 | 许可 | 常见限制 |
| --- | --- | --- |
| Kimi K2.5 / K2.6 / K2.7-Code | 修改版 MIT（license:other） | 再分发/商用可能有附加条件 |
| Kimi K3 | Kimi K3 License | 特定规模 MaaS 主体有附加条件 |
| MiniMax M3 / M4 | MiniMax Community License | 署名、通知、商业授权要求 |
| Qwen3.8-Flash-Next | Qwen Community License 1.0 | 商用 MaaS 另设要求 |
| GLM-5.3 | GLM 自有许可 | 与 -Flash 版（MIT）不同 |
| Devstral-2 | Mistral 自有许可 | 商用前核对 |
| HunyuanOCR | 自定义 | 商用前核对 |
| MiMo-V2.5-Pro / LongCat-Next / K2 Think V2 | 待核对 | 确认后再用 |

## 三个坑

1. **别按家族套许可**：同代 Qwen3.8-27B 是 Apache，Flash-Next 是社区许可；GLM-5.3-Flash 是 MIT，GLM-5.3 是自定义。按**具体版本**查。
2. **商用看三条**：月活阈值（如 Llama 系约 7 亿）、再分发限制、MaaS 附加条件。
3. **许可之外还有 AUP**：很多模型附可接受使用政策（不得用于违法、军事、深度伪造等），违反 AUP 同样构成违约。

## 一句话建议

- 要商用最省心：选 MIT（DeepSeek / GLM-5.2 / LongCat）或 Apache 2.0（Qwen 主系 / Gemma / gpt-oss）那批
- 用自定义许可模型前：把 LICENSE 和 AUP 都读一遍，必要时留档
- 拿不准就换模型，别赌条款
