# llm-on-a-budget-mac
LLMs that actually run on Apple Silicon M1 Pro (16GB). Tested models, inference configurations, benchmarks and screenshots.

<p align="center">
  <strong>Run powerful Local LLMs on an Apple M1 Pro with just 16GB of Unified Memory.</strong>
</p>

<p align="center">
  Real-world testing · Optimized configurations · Startup scripts · Benchmarks
</p>

---

## About

Running local Large Language Models on a Mac with only 16GB of unified memory can be challenging. Finding models that actually work, choosing the right quantization, configuring inference engines, and tuning memory usage often requires hours of experimentation.

**M1 Pro LLM Lab** aims to make that process easier.

This repository is a collection of tested LLMs that can run on an **Apple M1 Pro with 16GB RAM**, together with optimized inference-engine configurations, startup scripts, screenshots, and real-world performance measurements.

Instead of making people repeat the same experiments, this project shares configurations and findings so others can get up and running faster.

## What you'll find here

- **Tested LLMs:** Models that have been evaluated on an M1 Pro with 16GB unified memory.
- **Optimized configurations:** Custom settings for getting the best practical performance out of limited hardware.
- **Startup scripts:** Ready-to-use launch scripts for different inference engines.
- **Screenshots:** Actual model loading, memory usage, terminal output, and inference performance.
- **Benchmarks:** Generation speed, prompt processing, memory consumption, context length, and stability.
- **Practical findings:** What works, what doesn't, and which compromises are worth making.

## Supported inference engines

Configurations and experiments may include:

| Inference engine | Focus |
|---|---|
| llama.cpp | GGUF models, CPU/GPU offloading, MoE tuning |
| MLX | Apple Silicon native inference |
| Ollama | Convenient local model management |
| Magnitude | Memory-efficient local inference |
| Phollama | Disk-offloaded model inference |
| oMLX | Apple Silicon model serving |

Engine support depends on the individual model and available configurations.

## Hardware target

The primary testing platform is:

| Component | Specification |
|---|---|
| Device | MacBook Pro 16-inch |
| Processor | Apple M1 Pro |
| Unified memory | 16GB |
| Storage | 1TB SSD |
| Operating system | macOS |

Other Apple Silicon configurations are welcome as additional test environments, but results should always identify the hardware used.

## Model directory

Models are organized by model family, with individual folders containing configurations, screenshots, and test results.

```text
models/
├── qwen/
│   └── qwen4-35b-a3b-ora/
│       ├── README.md
│       ├── screenshots/
│       ├── llama-cpp/
│       ├── magnitude/
│       └── phollama/
├── deepseek/
├── nemotron/
├── minicpm/
└── other/
```

See [MODEL_INDEX.md](MODEL_INDEX.md) for the model catalogue.

## Benchmarking

Where possible, each model report includes:

| Metric | Description |
|---|---|
| Model size | Downloaded model file size |
| Quantization
