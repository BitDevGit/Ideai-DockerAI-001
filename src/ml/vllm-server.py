#!/usr/bin/env python3
"""
Simple vLLM-compatible API server for CPU testing
"""
from fastapi import FastAPI
from fastapi.responses import JSONResponse
import os

app = FastAPI()

MODEL_NAME = os.getenv("MODEL_NAME", "gpt2")

@app.get("/health")
async def health():
    return {"status": "healthy", "model": MODEL_NAME, "device": "cpu"}

@app.get("/v1/models")
async def list_models():
    return {
        "data": [
            {
                "id": MODEL_NAME,
                "object": "model",
                "created": 1234567890,
                "owned_by": "local"
            }
        ]
    }

@app.post("/v1/chat/completions")
async def chat_completions(request: dict):
    # Mock response for testing
    return {
        "id": "chatcmpl-test",
        "object": "chat.completion",
        "created": 1234567890,
        "model": MODEL_NAME,
        "choices": [
            {
                "index": 0,
                "message": {
                    "role": "assistant",
                    "content": "This is a mock response from the CPU-based LLM service. For full functionality, use GPU-enabled vLLM."
                },
                "finish_reason": "stop"
            }
        ],
        "usage": {
            "prompt_tokens": 10,
            "completion_tokens": 20,
            "total_tokens": 30
        }
    }

@app.post("/v1/completions")
async def completions(request: dict):
    # Mock response for testing
    return {
        "id": "cmpl-test",
        "object": "text_completion",
        "created": 1234567890,
        "model": MODEL_NAME,
        "choices": [
            {
                "text": "This is a mock completion from the CPU-based LLM service.",
                "index": 0,
                "finish_reason": "length"
            }
        ],
        "usage": {
            "prompt_tokens": 10,
            "completion_tokens": 20,
            "total_tokens": 30
        }
    }

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)

