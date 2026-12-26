#!/bin/bash
# Tuned for maximum decode throughput (tokens/sec) on M1 Pro / 16 GB:
#   - full GPU, no power/thermal pauses
#   - adaptive draft-row verification (engine picks the best accepted-tokens-per-cost)
#   - single concurrent request (fastest one-stream decode)
#   - Q8_0 experts, cached expert + PLE reads, bf16 state, nvfp4 KV, 13G Metal budget

MODEL="${MODEL:?Set MODEL to the main model path}"
DRAFT_MODEL="${DRAFT_MODEL:?Set DRAFT_MODEL to the draft model path}"
MODEL_ID="${MODEL_ID:-local/strata-gsq-rco}"
CTX="${CTX:-128000}"
E_MEM="${E_MEM:-5G}"

sleep 1
echo "Starting ${MODEL} server..."
sleep 1
echo "Context: $CTX"
sleep 1
echo "Expert memory: $E_MEM"

splash-m1 serve \
  --model "$MODEL_ID" \
  --model-dir "$MODEL_MODEL" \
  --draft-model "$DRAFT" \
  --max-memory 14.5G \
  --expert-memory "$E_MEM" \
  --max-context "$CTX" \
  --max-concurrent-requests 1 \
  --persistent-cache \
  --offline \
  --idle-release 10m \
  --state-format bf16 \
  --kv-format nvfp4 \
  --sampling-default temperature=1 \
  --sampling-default top_p=0.95 \
  --sampling-default top_k=20 \
  --sampling-default presence_penalty=0.0 \
  --weights original \
  --gpu-share 100 \
  --verify-rows auto \


