#!/bin/bash

# LangScout + LangGraph Application Deployment Script
# This script sets up and deploys the complete LangScout monitoring solution
# with your LangGraph agentic AI application

set -e

echo "🚀 Starting LangScout + LangGraph Application Deployment"
echo "========================================================"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_step() {
    echo -e "${BLUE}[STEP]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if Docker is installed and running
print_step "Checking Docker installation..."
if ! command -v docker &> /dev/null; then
    print_error "Docker is not installed. Please install Docker first."
    exit 1
fi

if ! docker info &> /dev/null; then
    print_error "Docker is not running. Please start Docker first."
    exit 1
fi

print_success "Docker is installed and running"

# Check if Docker Compose is available
print_step "Checking Docker Compose..."
if ! command -v docker-compose &> /dev/null && ! docker compose version &> /dev/null; then
    print_error "Docker Compose is not available. Please install Docker Compose."
    exit 1
fi

print_success "Docker Compose is available"

# Create environment file if it doesn't exist
print_step "Setting up environment configuration..."
if [ ! -f .env ]; then
    print_warning ".env file not found. Creating template..."
    cp .env.example .env 2>/dev/null || echo "Please create .env file manually"
fi

# Stop any existing containers
print_step "Stopping existing containers..."
docker-compose down --remove-orphans 2>/dev/null || true

# Pull latest LangScout images
print_step "Pulling latest LangScout images..."
docker-compose pull langscout-ui langscout-api langscout-ingest langscout-mongodb

# Build your application
print_step "Building LangGraph application..."
docker-compose build bot-langscout

# Start all services
print_step "Starting all services..."
docker-compose up -d

# Wait for services to be ready
print_step "Waiting for services to start..."
sleep 30

# Check service health
print_step "Checking service health..."
services=("langscout-mongodb" "langscout-ingest" "langscout-api" "langscout-ui" "bot-langscout")

for service in "${services[@]}"; do
    if docker-compose ps --services --filter status=running | grep -q "^$service$"; then
        print_success "$service is running"
    else
        print_error "$service is not running"
        docker-compose logs $service
    fi
done

# Display access information
echo
echo "🎉 Deployment Complete!"
echo "======================="
echo
echo "Access your applications at:"
echo "├── 🤖 LangGraph Bot:      http://localhost:8501"
echo "├── 📊 LangScout UI:       http://localhost:3000"
echo "├── 🔗 LangScout API:      http://localhost:1994"
echo "├── 📥 LangScout Ingest:   http://localhost:1984"
echo "└── 🗄️  MongoDB:           mongodb://localhost:27017"
echo
echo "📋 Next Steps:"
echo "1. Open http://localhost:8501 to access your LangGraph application"
echo "2. Open http://localhost:3000 to view LangScout monitoring dashboard"
echo "3. Use your bot - all traces will automatically appear in LangScout"
echo "4. Check logs with: docker-compose logs -f [service-name]"
echo
echo "🛑 To stop all services: docker-compose down"
echo "🔄 To restart services: docker-compose restart"
echo "📦 To update images: docker-compose pull && docker-compose up -d"