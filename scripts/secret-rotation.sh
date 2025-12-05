#!/bin/bash

# Automated secret rotation for production

echo "Rotating database secrets..."
aws secretsmanager rotate-secret \
  --secret-id osint/production/database \
  --rotation-rules AutomaticallyAfterDays=30 || echo "Secret rotation not configured"

echo "Rotating API keys..."
aws secretsmanager rotate-secret \
  --secret-id osint/production/api-keys \
  --rotation-rules AutomaticallyAfterDays=7 || echo "Secret rotation not configured"

echo "Secret rotation completed!"

