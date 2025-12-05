FROM python:3.10-slim

WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y \
    gcc \
    g++ \
    && rm -rf /var/lib/apt/lists/*

# Install Python dependencies
RUN pip install --no-cache-dir \
    fastapi \
    uvicorn

# Copy server script  
COPY src/ml/tgi-server.py ./tgi-server.py

EXPOSE 80

CMD ["python", "tgi-server.py"]

