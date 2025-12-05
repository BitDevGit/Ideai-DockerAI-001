# OSINT Platform - Running Status

## ✅ Services Running Locally

All core services are up and running!

### Running Services

| Service | Status | URL | Port |
|---------|--------|-----|------|
| **Frontend** | ✅ Running | http://localhost:3001 | 3001 |
| **Backend API** | ✅ Running | http://localhost:8000 | 8000 |
| **PostgreSQL** | ✅ Running | localhost:5432 | 5432 |
| **Redis** | ✅ Running | localhost:6379 | 6379 |
| **ChromaDB** | ✅ Running | http://localhost:8001 | 8001 |

### Service Health Checks

```bash
# Backend health check
curl http://localhost:8000/api/health

# Frontend
open http://localhost:3001
```

### Container Status

```bash
docker-compose ps
```

### View Logs

```bash
# All services
docker-compose logs -f

# Specific service
docker-compose logs -f frontend
docker-compose logs -f backend
```

### Stop Services

```bash
docker-compose down
```

### Restart Services

```bash
docker-compose restart
```

## Notes

- Frontend is running on port **3001** (port 3000 was already in use)
- Backend API is accessible at http://localhost:8000/api/health
- All database services (PostgreSQL, Redis, ChromaDB) are running
- LLM services (vLLM, TGI) are not started as they require GPU support

## Next Steps

1. Access the frontend at http://localhost:3001
2. Test the backend API at http://localhost:8000/api/health
3. Configure your `.env` file with actual API keys
4. Start implementing your OSINT features!

