#!/bin/bash

echo "=========================================="
echo "OSINT Platform - Service Health Check"
echo "=========================================="
echo ""

echo "✅ Frontend (Next.js)"
echo "   URL: http://localhost:3001"
curl -s -o /dev/null -w "   Status: %{http_code}\n" http://localhost:3001
echo ""

echo "✅ Backend API (Express)"
echo "   URL: http://localhost:8000/api/health"
curl -s http://localhost:8000/api/health | python3 -m json.tool 2>/dev/null || curl -s http://localhost:8000/api/health
echo ""

echo "✅ PostgreSQL"
echo "   Port: 5432"
docker-compose ps postgres | grep -q "Up" && echo "   Status: Running" || echo "   Status: Not Running"
echo ""

echo "✅ Redis"
echo "   Port: 6379"
docker-compose ps redis | grep -q "Up" && echo "   Status: Running" || echo "   Status: Not Running"
echo ""

echo "✅ ChromaDB"
echo "   URL: http://localhost:8001"
curl -s http://localhost:8001/api/v1/heartbeat 2>&1 | head -1
echo ""

echo "✅ vLLM (CPU Mode)"
echo "   URL: http://localhost:8002"
curl -s http://localhost:8002/health | python3 -m json.tool 2>/dev/null || curl -s http://localhost:8002/health
echo ""

echo "✅ TGI (CPU Mode)"
echo "   URL: http://localhost:8003"
curl -s http://localhost:8003/health | python3 -m json.tool 2>/dev/null || curl -s http://localhost:8003/health
echo ""

echo "=========================================="
echo "All Services Status"
echo "=========================================="
docker-compose ps

