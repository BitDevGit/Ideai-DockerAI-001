#!/usr/bin/env python3
"""
Simple TGI-compatible API server for CPU testing
"""
from fastapi import FastAPI
from fastapi.responses import JSONResponse
import os

app = FastAPI()

MODEL_ID = os.getenv("MODEL_ID", "gpt2")

@app.get("/health")
async def health():
    return {"status": "healthy", "model": MODEL_ID, "device": "cpu"}

@app.get("/")
async def root():
    return {"status": "TGI-compatible API running", "model": MODEL_ID}

@app.post("/generate")
async def generate(request: dict):
    # Mock response for testing
    inputs = request.get("inputs", "")
    return {
        "generated_text": f"This is a mock response from the CPU-based TGI service. Input: {inputs[:50]}..."
    }

@app.post("/generate_stream")
async def generate_stream(request: dict):
    # Mock streaming response
    inputs = request.get("inputs", "")
    return {
        "generated_text": f"Mock streaming response for: {inputs[:50]}..."
    }

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=80)

