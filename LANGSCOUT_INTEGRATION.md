# LangScout Integration with LangGraph AgenticAI Bot

## Overview

This guide provides complete setup instructions for integrating your LangGraph AgenticAI application with LangScout for comprehensive monitoring, tracing, and observability.

## 🚀 Quick Start

### 1. Prerequisites

- Docker and Docker Compose installed
- macOS/Linux/Windows with WSL2
- At least 4GB RAM available
- Ports 3000, 8501, 1984, 1994, 27017 available

### 2. One-Command Deployment

```bash
./deploy.sh
```

This script will:
- Check Docker installation
- Pull LangScout images
- Build your application
- Start all services
- Display access URLs

### 3. Access Your Applications

After deployment:
- **Your Bot**: http://localhost:8501
- **LangScout Dashboard**: http://localhost:3000
- **LangScout API**: http://localhost:1994
- **LangScout Ingest**: http://localhost:1984

## 🔧 Manual Setup

### Step 1: Environment Configuration

1. Copy the example environment file:
```bash
cp .env.example .env
```

2. Edit `.env` file with your API keys:
```bash
# LangScout Integration
LANGSCOUT_ENDPOINT=http://localhost:1984
LANGSCOUT_PROJECT=bot-langscout-local
ENABLE_LANGSCOUT_TRACING=true

# Your API Keys
GROQ_API_KEY=your_groq_api_key_here
OPENAI_API_KEY=your_openai_api_key_here
TAVILY_API_KEY=your_tavily_api_key_here
```

### Step 2: Start Services

```bash
# Start all services
docker-compose up -d

# View logs
docker-compose logs -f

# Check service status
docker-compose ps
```

### Step 3: Verify Integration

1. Open your bot at http://localhost:8501
2. Send a message to your bot
3. Open LangScout at http://localhost:3000
4. Navigate to "bot-langscout-local" project
5. Verify traces are appearing

## 📊 LangScout Features

### Trace Monitoring
- View all LLM calls and responses
- Track token usage and costs
- Monitor latency and performance
- Debug conversation flows

### Project Organization
- Separate environments (dev, staging, production)
- Filter traces by project
- Search and query capabilities

### Analytics
- Token usage analytics
- Cost tracking
- Performance metrics
- Error monitoring

## 🐳 Docker Services

### LangScout Services
- **langscout-ui** (Port 3000): Web dashboard
- **langscout-api** (Port 1994): Backend API
- **langscout-ingest** (Port 1984): Trace ingestion
- **langscout-mongodb** (Port 27017): Database

### Your Application
- **bot-langscout** (Port 8501): Your Streamlit app

## 🌐 Production Deployment

### For Production Use

1. **Update Environment Variables**:
```bash
# Production environment
LANGSCOUT_PROJECT=bot-langscout-production
LANGSCOUT_ENDPOINT=http://your-domain.com:1984
```

2. **Use External MongoDB**:
   - Set up MongoDB Atlas
   - Update connection strings in LangScout env files
   - Configure authentication

3. **Enable Authentication**:
```bash
# In langscout/packages/ui/.env.docker
NEXTAUTH_ENABLE=true
NEXTAUTH_URL=http://your-domain.com:3000
NEXTAUTH_SECRET=your-secret-key

# GitHub OAuth
NEXTAUTH_GITHUB=true
NEXTAUTH_GITHUB_ID=your-github-client-id
NEXTAUTH_GITHUB_SECRET=your-github-client-secret
```

4. **Use Reverse Proxy**:
   - Set up Nginx or Traefik
   - Configure SSL certificates
   - Map custom domains

### Cloud Deployment Options

#### Option 1: Docker Compose on VPS
```bash
# On your server
git clone your-repo
cd your-project
./deploy.sh
```

#### Option 2: Kubernetes
- Convert docker-compose to k8s manifests
- Use Helm charts for LangScout
- Configure ingress and services

#### Option 3: Cloud Container Services
- AWS ECS/Fargate
- Google Cloud Run
- Azure Container Instances

## 🔧 Configuration Details

### LangScout Environment Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `LANGSCOUT_ENDPOINT` | Ingest server URL | `http://localhost:1984` |
| `LANGSCOUT_PROJECT` | Project name for traces | `bot-langscout-local` |
| `ENABLE_LANGSCOUT_TRACING` | Enable/disable tracing | `true` |

### Project Naming Convention
- **Local Development**: `bot-langscout-local`
- **Development**: `bot-langscout-dev` 
- **Staging**: `bot-langscout-staging`
- **Production**: `bot-langscout-production`

## 🛠️ Troubleshooting

### Common Issues

1. **Services Not Starting**:
```bash
# Check logs
docker-compose logs [service-name]

# Restart services
docker-compose restart
```

2. **Port Conflicts**:
```bash
# Check what's using ports
lsof -i :3000
lsof -i :8501

# Kill processes or change ports in docker-compose.yml
```

3. **Traces Not Appearing**:
   - Verify `LANGCHAIN_TRACING_V2=true`
   - Check ingest server is running
   - Verify endpoint URL is correct
   - Check network connectivity

4. **Memory Issues**:
```bash
# Check container resource usage
docker stats

# Increase Docker memory limit
# Docker Desktop > Settings > Resources
```

### Debugging Commands

```bash
# View all container logs
docker-compose logs

# Follow logs for specific service
docker-compose logs -f bot-langscout

# Execute commands in container
docker-compose exec bot-langscout bash

# Check container health
docker-compose ps
docker inspect [container-name]
```

## 📈 Monitoring & Maintenance

### Regular Tasks

1. **Monitor Resource Usage**:
```bash
docker stats
df -h  # Check disk space
```

2. **Update Images**:
```bash
docker-compose pull
docker-compose up -d
```

3. **Backup MongoDB**:
```bash
docker-compose exec langscout-mongodb mongodump --out /backup
```

4. **Clean Up**:
```bash
# Remove unused images
docker image prune

# Remove unused volumes
docker volume prune
```

### Performance Optimization

1. **Database Indexing**: Configure MongoDB indexes for better query performance
2. **Log Rotation**: Set up log rotation for containers
3. **Resource Limits**: Configure memory and CPU limits in docker-compose.yml

## 🔐 Security Considerations

### For Production

1. **Change Default Credentials**:
   - MongoDB root password
   - NextAuth secret key

2. **Network Security**:
   - Use internal networks
   - Limit exposed ports
   - Configure firewall rules

3. **Data Privacy**:
   - Review trace data content
   - Configure data retention policies
   - Implement access controls

## 📞 Support

### Getting Help

1. **LangScout Issues**: [GitHub Issues](https://github.com/CapgeminiInventUK/langscout/issues)
2. **Discord Community**: [Join Discord](https://discord.gg/VH95CUQHqH)
3. **Documentation**: [LangScout Docs](https://github.com/CapgeminiInventUK/langscout)

### Useful Resources

- [LangChain Tracing Documentation](https://docs.langchain.com/tracing)
- [Docker Compose Documentation](https://docs.docker.com/compose/)
- [MongoDB Atlas Documentation](https://docs.atlas.mongodb.com/)

---

## Next Steps After Deployment

1. **Test Your Bot**: Send messages and verify traces appear in LangScout
2. **Explore LangScout UI**: Familiarize yourself with the dashboard
3. **Set Up Projects**: Create different projects for dev/staging/prod
4. **Configure Monitoring**: Set up alerts and monitoring
5. **Scale as Needed**: Move to production-ready infrastructure