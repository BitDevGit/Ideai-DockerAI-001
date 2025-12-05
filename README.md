# OSINT Platform

A comprehensive Open Source Intelligence (OSINT) platform with Docker multi-container setup and AWS deployment capabilities.

## Project Structure

```
├── docker-compose.yml          # Local development setup
├── docker-compose.prod.yml     # Production configuration
├── docker-model-runner.yml     # Model runner configuration
├── docker/                     # Dockerfiles
│   ├── app.Dockerfile
│   ├── vllm.Dockerfile
│   ├── nginx.Dockerfile
│   ├── databricks.Dockerfile
│   ├── scraper.Dockerfile
│   ├── prod.Dockerfile
│   └── security.Dockerfile
├── infra/                      # Infrastructure as Code
│   ├── terraform/              # Terraform configurations
│   └── docker-model-runner/
├── src/                        # Source code
│   ├── frontend/               # Next.js + React
│   ├── backend/                # API services
│   ├── scraper/                # OSINT scraping tools
│   ├── llm/                    # LangChain/LangGraph pipelines
│   └── ml/                     # Fine-tuning & inference
├── scripts/                    # Deployment scripts
└── .github/workflows/          # CI/CD pipelines
```

## Quick Start

### 1. Clone and Setup

```bash
git clone <your-repo>
cd Ideai-DockerAI-001

# Copy environment files
cp .env.example .env

# Edit .env with your actual values
nano .env
```

### 2. Start Locally

```bash
# Build and start all services
docker-compose build
docker-compose up -d

# Initialize Docker Model Runner (if available)
docker model init
docker model apply -f docker-model-runner.yml

# Check running services
docker-compose ps
```

### 3. Access Services

- Frontend: http://localhost:3000
- Backend API: http://localhost:8000/api/health
- ChromaDB: http://localhost:8001
- vLLM: http://localhost:8002
- TGI: http://localhost:8003

### 4. Development Workflow

```bash
# Start development environment with hot reload
docker-compose up --build frontend backend

# Run database migrations
docker-compose exec backend npx drizzle-kit push
```

## Deployment to AWS

### Prerequisites

- AWS CLI configured
- Terraform installed
- Docker installed

### Deploy

```bash
# Make scripts executable
chmod +x scripts/deploy.sh
chmod +x scripts/secret-rotation.sh

# Deploy to AWS
./scripts/deploy.sh
```

## Environment Variables

See `.env.example` for all required environment variables:

- Database credentials
- Vector store API keys (Pinecone)
- LLM API keys (OpenAI, HuggingFace)
- External service tokens (Mapbox, Databricks)
- Scraping configuration

## Infrastructure

Terraform configurations are in `infra/terraform/`:

- VPC with public/private subnets
- RDS PostgreSQL database
- ElastiCache Redis
- ECS cluster
- ECR repositories
- SageMaker for LLM inference

## CI/CD

GitHub Actions workflow (`.github/workflows/deploy.yml`) handles:

- Automated testing
- Building and pushing Docker images to ECR
- Deploying to ECS

## Security

- Security scanning with Trivy and Grype
- Distroless base images for production
- Non-root user execution
- Secret rotation scripts
- Encrypted data at rest and in transit

## Monitoring

```bash
# Check deployment status
aws ecs describe-services \
  --cluster osint-cluster \
  --services osint-service \
  --region us-east-1

# View logs
aws logs tail /ecs/osint-service \
  --follow \
  --region us-east-1
```

## License

MIT

