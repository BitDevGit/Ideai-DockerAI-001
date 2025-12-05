#!/usr/bin/env python3
"""
Databricks Integration Service
"""
import os
from dotenv import load_dotenv

load_dotenv()

def main():
    """Main application function"""
    databricks_host = os.getenv('DATABRICKS_HOST')
    print(f"Databricks service started, connecting to {databricks_host}")
    print("Databricks service is running...")

if __name__ == '__main__':
    main()

