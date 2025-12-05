FROM python:3.10-slim

WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y \
    gcc \
    g++ \
    && rm -rf /var/lib/apt/lists/*

# Install Python dependencies for CPU inference
RUN pip install --no-cache-dir \
    transformers \
    torch \
    accelerate \
    fastapi \
    uvicorn

# Copy server script
COPY src/ml/vllm-server.py ./vllm-server.py

EXPOSE 8000

CMD ["python", "vllm-server.py"]

