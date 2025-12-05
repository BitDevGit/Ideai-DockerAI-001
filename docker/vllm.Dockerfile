FROM nvidia/cuda:12.1.0-base-ubuntu22.04

WORKDIR /app

# Install Python and dependencies
RUN apt-get update && apt-get install -y \
    python3.10 \
    python3-pip \
    git \
    && rm -rf /var/lib/apt/lists/*

# Install vLLM
RUN pip3 install vllm

# Create non-root user
RUN useradd -m -u 1000 vllmuser

USER vllmuser

EXPOSE 8000

CMD ["python3", "-m", "vllm.entrypoints.openai.api_server", \
    "--host", "0.0.0.0", \
    "--port", "8000", \
    "--model", "${MODEL_NAME:-meta-llama/Llama-2-13b-chat-hf}", \
    "--tensor-parallel-size", "${TP_SIZE:-1}"]

