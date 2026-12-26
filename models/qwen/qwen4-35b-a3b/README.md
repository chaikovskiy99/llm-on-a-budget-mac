# Qwen4-35B-A3B Strata GSQ-RCO IQ3_XXS — Splash-M1

Optimized Splash-M1 inference configuration for running **Qwen4-35B-A3B Strata GSQ-RCO IQ3_XXS** on an Apple Silicon M1 Pro with 16GB unified memory.

This configuration focuses on maximizing decode throughput while keeping memory usage manageable through expert caching, persistent caching, speculative decoding, and quantized KV cache.


## Hardware target

| Component | Configuration |
|---|---|
| Device | MacBook Pro M1 Pro |
| Unified Memory | 16GB |
| GPU | Apple Silicon Metal |
| Inference Engine | Splash-M1 |
| Model | Qwen4-35B-A3B Strata GSQ-RCO IQ3_XXS |
| Concurrency | 1 request |

## Features

- **Full GPU allocation:** `--gpu-share 100`
- **Adaptive speculative verification:** `--verify-rows auto`
- **Expert caching:** Configurable expert memory allocation
- **Persistent cache:** Reduces repeated loading overhead
- **BF16 state:** Preserves state precision
- **NVFP4 KV cache:** Reduces KV cache memory requirements
- **Single-request execution:** Prioritizes single-stream decode throughput
- **Offline operation:** `--offline` avoids online model resolution

## Requirements

- Apple Silicon Mac
- macOS
- Splash-M1 installed and available in PATH
- Qwen4-35B-A3B Strata GSQ-RCO IQ3_XXS GGUF model files
- Qwen4-35B-A3B DFlash2 draft model (if using speculative decoding)

## Model Download

### Model information

| Property | Value |
|---|---|
| Model | Qwen4-35B-A3B |
| Quantization | GSQ-RCO IQ3_XXS |
| Format | GGUF |
| Source | Hugging Face |

### Download using Hugging Face CLI

Install the Hugging Face CLI:

```bash
brew install huggingface-cli
```

Download the model:

```bash
hf download lethalbeats/Qwen4-35B-A3B-GSQ-RCO-IQ3_XXS-Strata-GGUF \
  --local-dir ~/models/qwen4-gsq-rco-iq3xxs
```

### Manual download

Download the required GGUF shards from the [Hugging Face repository](https://huggingface.co/lethalbeats/Qwen4-35B-A3B-GSQ-RCO-IQ3_XXS-Strata-GGUF/tree/main).

Keep both shards in the same directory.

### Configure the launcher

Set the model path before running the startup script:

```bash
export MODEL="/path/to/first-model-shard.gguf"
export DRAFT_MODEL="/path/to/draft-model"
```

Then start the server:

```bash
./start.sh
```

### Notes

- Download all required model shards.
- The draft model is downloaded separately.
- Model paths are configurable through environment variables.
- Model weights are not included in this repository.



## Configuration

The startup script accepts environment variables, allowing model paths and memory settings to be changed without editing the script.

| Variable | Default | Description |
|---|---|---|
| `MODEL` | Required | Path to the main model GGUF file |
| `DRAFT_MODEL` | `$HOME/models/Qwen4-35B-A3B-DFlash2` | Draft model path |
| `CTX` | `128000` | Maximum context length |
| `EMEM` | `5G` | Expert memory allocation |

## Usage

Make the script executable:

```bash
chmod +x start.sh
```

Set your model path and launch:

```bash
MODEL="/path/to/Qwen4-35B-A3B-Ora-00001-of-00002.gguf" ./start.sh
```

### Customize context and expert memory

```bash
MODEL="/path/to/model.gguf" \
DRAFT_MODEL="/path/to/draft-model" \
CTX=96000 \
EMEM=5G \
./start.sh
```

### Use different memory allocation

```bash
MODEL="/path/to/model.gguf" EMEM=4G ./start.sh
```

## Performance tuning

The default configuration prioritizes single-request decode throughput.

| Setting | Default | Purpose |
|---|---|---|
| GPU share | 100% | Maximum GPU allocation |
| Concurrent requests | 1 | Avoids competing inference workloads |
| Expert memory | 5G | Expert cache allocation |
| Context | 128K | Maximum configured context |
| State format | BF16 | State precision |
| KV format | NVFP4 | Reduced KV cache footprint |
| Verify rows | Auto | Adaptive speculative verification |
| Persistent cache | Enabled | Reuse cached data |
| Idle release | 10 minutes | Release idle model resources |

### Important

The configured context length is not a guarantee that the full context will fit in available memory. Actual capacity depends on model weights, expert cache, KV cache, runtime overhead, and system memory pressure.

Likewise, NVFP4 and BF16 support and behaviour depend on the installed Splash-M1 build.

## Performance expectations

Results should be measured on the target hardware rather than assumed from configuration settings.

When publishing benchmark results, include:

- Generation speed (tokens/sec)
- Prompt processing speed (tokens/sec)
- Time to first token
- Peak memory usage
- Swap usage
- Actual context length tested
- Engine version
- Model quantization

## Notes

- The model path must point to the first GGUF shard when using a split model.
- Keep all required model shards together.
- The draft model is optional only if the installed engine supports running without speculative decoding.
- Changing expert memory or context settings can affect performance and stability.
- This configuration is experimental and may need adjustment for different Splash-M1 versions.

## License

MIT License. See the repository's `LICENSE` file.

---

**Goal:** Make high-performance local LLM inference more accessible on hardware with limited unified memory.
