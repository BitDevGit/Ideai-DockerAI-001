#!/usr/bin/env python3
"""
OSINT Scraping Orchestrator
"""
import os
import redis
from dotenv import load_dotenv

load_dotenv()

def main():
    """Main orchestrator function"""
    redis_url = os.getenv('REDIS_URL', 'redis://redis:6379')
    r = redis.from_url(redis_url)
    
    print(f"Orchestrator started, connected to Redis at {redis_url}")
    print("Orchestrator is running...")

if __name__ == '__main__':
    main()

