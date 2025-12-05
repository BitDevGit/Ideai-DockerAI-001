# OSINT Platform

A comprehensive **Open Source Intelligence (OSINT)** platform built with modern microservices architecture, enabling automated collection, analysis, and visualization of publicly available information.

## 🌟 What is OSINT?

**OSINT (Open Source Intelligence)** is intelligence gathered from publicly available sources. This platform enables you to:

- **Collect** data from websites, social media, public records, and technical sources
- **Analyze** information using AI/ML models and natural language processing
- **Correlate** data from multiple sources to build comprehensive intelligence
- **Visualize** findings through interactive dashboards and relationship graphs
- **Automate** repetitive OSINT tasks and workflows

## 🚀 What This Platform Enables

### Core Capabilities

1. **Automated Data Collection**
   - Web scraping from multiple sources
   - Social media monitoring
   - Public records aggregation
   - Technical data gathering (DNS, WHOIS, IP analysis)

2. **Intelligent Analysis**
   - LLM-powered text analysis and summarization
   - Entity extraction and relationship mapping
   - Pattern recognition and anomaly detection
   - Automated report generation

3. **Data Management**
   - Vector database for semantic search
   - Relational database for structured data
   - Caching layer for performance
   - Data correlation and enrichment

4. **Visualization & Reporting**
   - Interactive dashboards
   - Timeline visualization
   - Relationship graphs
   - Export capabilities

### Use Cases

- **Security Research**: Threat intelligence, vulnerability assessment, digital forensics
- **Investigative Journalism**: Fact-checking, source verification, research automation
- **Business Intelligence**: Competitive analysis, market research, due diligence
- **Law Enforcement**: Legal investigations using public data sources
- **Cybersecurity**: Threat hunting, attack surface mapping, security assessments

## 🏗️ Architecture

### Technology Stack

**Frontend**
- Next.js 14 with React and TypeScript
- Modern UI with responsive design

**Backend**
- Express.js RESTful API
- Node.js runtime

**Databases**
- PostgreSQL - Structured data storage
- Redis - Caching and job queues
- ChromaDB - Vector database for semantic search

**AI/ML Services**
- vLLM - High-performance LLM inference
- TGI (Text Generation Inference) - HuggingFace model serving
- LangChain/LangGraph - AI pipeline orchestration

**Infrastructure**
- Docker & Docker Compose - Containerization
- Terraform - Infrastructure as Code
- AWS - Cloud deployment (ECS, RDS, ElastiCache, SageMaker)
- GitHub Actions - CI/CD automation

### Service Architecture

```
┌─────────────┐
│  Frontend   │ (Next.js - Port 3001)
│  (Next.js)  │
└──────┬──────┘
       │
       ▼
┌─────────────┐
│   Backend    │ (Express - Port 8000)
│     API     │
└──────┬──────┘
       │
   ┌───┴───┬──────────┬──────────┐
   │       │          │          │
   ▼       ▼          ▼          ▼
┌─────┐ ┌──────┐ ┌────────┐ ┌─────┐
│Postgres│ │Redis│ │ChromaDB│ │vLLM│
│  :5432 │ │:6379│ │  :8001 │ │:8002│
└─────┘ └──────┘ └────────┘ └─────┘
                              │
                              ▼
                           ┌─────┐
                           │ TGI │
                           │:8003│
                           └─────┘
```

## 📦 Project Structure

```
├── docker-compose.yml          # Local development setup
├── docker-compose.prod.yml     # Production configuration
├── docker-model-runner.yml     # Model runner configuration
├── docker/                     # Dockerfiles
│   ├── app.Dockerfile          # Frontend application
│   ├── backend.Dockerfile     # Backend API
│   ├── vllm.Dockerfile        # GPU vLLM inference
│   ├── vllm-cpu.Dockerfile    # CPU vLLM (local testing)
│   ├── tgi-cpu.Dockerfile     # CPU TGI (local testing)
│   └── ...
├── infra/                      # Infrastructure as Code
│   └── terraform/              # Terraform configurations
├── src/                        # Source code
│   ├── frontend/               # Next.js application
│   ├── backend/                # Express.js API
│   ├── scraper/                # OSINT scraping tools
│   ├── llm/                    # LangChain/LangGraph pipelines
│   └── ml/                     # ML inference services
├── scripts/                    # Deployment scripts
└── .github/workflows/          # CI/CD pipelines
```

## 🚀 Quick Start

### Prerequisites

- Docker and Docker Compose
- Node.js 18+ (for local development)
- Python 3.10+ (for scraping services)
- AWS CLI (for deployment)
- Terraform (for infrastructure)

### Local Development

1. **Clone and Setup**
   ```bash
   git clone <your-repo>
   cd Ideai-DockerAI-001
   cp .env.example .env
   # Edit .env with your actual values
   ```

2. **Start Services**
   ```bash
   docker-compose build
   docker-compose up -d
   ```

3. **Verify Services**
   ```bash
   ./scripts/test-services.sh
   ```

4. **Access Services**
   - Frontend: http://localhost:3001
   - Backend API: http://localhost:8000/api/health
   - ChromaDB: http://localhost:8001
   - vLLM: http://localhost:8002
   - TGI: http://localhost:8003

### Testing Services

```bash
# Backend health check
curl http://localhost:8000/api/health

# vLLM API
curl http://localhost:8002/health

# TGI API
curl http://localhost:8003/health

# ChromaDB
curl http://localhost:8001/api/v1/heartbeat
```

## 📚 Documentation

- **[QUICKSTART.md](QUICKSTART.md)** - Quick start guide
- **[DONE.md](DONE.md)** - Completed tasks
- **[TODO.md](TODO.md)** - Future development tasks
- **[STATUS.md](STATUS.md)** - Service status documentation
- **[ALL-SERVICES-RUNNING.md](ALL-SERVICES-RUNNING.md)** - Service verification guide

## 🔧 Configuration

### Environment Variables

See `.env.example` for all required environment variables:

- **Database**: PostgreSQL connection strings
- **Vector Stores**: Pinecone API keys
- **LLM APIs**: OpenAI, HuggingFace tokens
- **External Services**: Mapbox, Databricks credentials
- **Scraping**: Proxy services, user agents

### Docker Services

The platform runs 7 core services:

1. **Frontend** - Next.js web application
2. **Backend** - Express.js API server
3. **PostgreSQL** - Primary database
4. **Redis** - Cache and job queue
5. **ChromaDB** - Vector database
6. **vLLM** - LLM inference service
7. **TGI** - Text generation service

## 🚢 Deployment

### AWS Deployment

1. **Configure AWS**
   ```bash
   export AWS_ACCOUNT_ID=your-account-id
   export AWS_REGION=us-east-1
   ```

2. **Deploy**
   ```bash
   ./scripts/deploy.sh
   ```

3. **Infrastructure**
   ```bash
   cd infra/terraform
   terraform init
   terraform apply
   ```

### CI/CD

GitHub Actions automatically:
- Runs tests on pull requests
- Builds Docker images
- Pushes to ECR
- Deploys to ECS

## 🛠️ Development

### Adding New Features

1. **Frontend**: Add components in `src/frontend/`
2. **Backend**: Add routes in `src/backend/`
3. **Scrapers**: Add modules in `src/scraper/`
4. **Services**: Add services in respective directories

### Running Tests

```bash
# Test all services
./scripts/test-services.sh

# View logs
docker-compose logs -f [service-name]
```

### Hot Reload

```bash
# Development mode with hot reload
docker-compose up frontend backend
```

## 🔒 Security

- Security scanning with Trivy and Grype
- Distroless base images for production
- Non-root user execution
- Encrypted data at rest and in transit
- Secret rotation automation
- Compliance features (GDPR, CCPA ready)

## 📊 Monitoring

```bash
# Check service status
docker-compose ps

# View logs
docker-compose logs -f

# Monitor resources
docker stats
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

## 📝 License

MIT License - see LICENSE file for details

## 🎯 Roadmap

See [TODO.md](TODO.md) for detailed roadmap and upcoming features.

### Current Status

✅ **Phase 1-4 Complete**: Infrastructure, local setup, and core services running
🔄 **Phase 5-6 In Progress**: Core OSINT functionality development
📋 **Phase 7+ Planned**: Advanced features, optimization, scaling

## 💡 Key Features

- **Microservices Architecture**: Scalable, maintainable, and cloud-ready
- **AI-Powered Analysis**: LLM integration for intelligent data processing
- **Vector Search**: Semantic search capabilities with ChromaDB
- **Automated Workflows**: Scraping orchestration and job management
- **Modern UI**: Responsive Next.js frontend with real-time updates
- **Production Ready**: Complete CI/CD, infrastructure as code, and deployment automation

## 🆘 Support

- Check [QUICKSTART.md](QUICKSTART.md) for setup help
- Review [STATUS.md](STATUS.md) for service troubleshooting
- See [TODO.md](TODO.md) for development roadmap

---

**Built with ❤️ for the OSINT community**

*Last Updated: December 5, 2025*
