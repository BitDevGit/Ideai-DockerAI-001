# Quick Start Guide

## Prerequisites

- Docker and Docker Compose installed
- Node.js 18+ (for local development)
- Python 3.10+ (for scraping services)
- AWS CLI (for deployment)
- Terraform (for infrastructure)

## Local Development Setup

### 1. Environment Configuration

```bash
# Copy environment template
cp .env.example .env

# Edit with your actual values
nano .env  # or use your preferred editor
```

### 2. Start Services

```bash
# Build all containers
docker-compose build

# Start all services
docker-compose up -d

# View logs
docker-compose logs -f

# Check service status
docker-compose ps
```

### 3. Access Services

- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:8000/api/health
- **ChromaDB**: http://localhost:8001
- **vLLM**: http://localhost:8002
- **TGI**: http://localhost:8003

### 4. Development Workflow

```bash
# Start specific services for development
docker-compose up frontend backend

# Run database migrations
docker-compose exec backend npm run migrate

# Execute commands in containers
docker-compose exec backend bash
docker-compose exec frontend sh
```

### 5. Stop Services

```bash
# Stop all services
docker-compose down

# Stop and remove volumes
docker-compose down -v
```

## Testing

```bash
# Test backend health
curl http://localhost:8000/api/health

# Test frontend
curl http://localhost:3000
```

## Production Deployment

### 1. Configure AWS

```bash
# Set AWS credentials
export AWS_ACCOUNT_ID=your-account-id
export AWS_REGION=us-east-1
export VERSION=1.0.0
```

### 2. Deploy

```bash
# Run deployment script
./scripts/deploy.sh
```

### 3. Verify Deployment

```bash
# Check ECS services
aws ecs describe-services \
  --cluster osint-cluster \
  --services osint-service \
  --region us-east-1

# View logs
aws logs tail /ecs/osint-service --follow
```

## Troubleshooting

### Services won't start

```bash
# Check Docker logs
docker-compose logs [service-name]

# Verify environment variables
docker-compose config
```

### Database connection issues

```bash
# Check PostgreSQL is running
docker-compose ps postgres

# Test connection
docker-compose exec postgres psql -U osint_user -d osint_db
```

### GPU not available for LLM services

```bash
# Check NVIDIA Docker runtime
docker run --rm --gpus all nvidia/cuda:12.1.0-base-ubuntu22.04 nvidia-smi
```

## Next Steps

1. Configure your `.env` file with actual API keys
2. Set up your database schema
3. Implement your scraping logic
4. Configure LLM models
5. Set up monitoring and logging

