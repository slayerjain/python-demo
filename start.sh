#!/bin/bash

echo "=== Python REST API Startup Script ==="
echo

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed. Please install Docker first."
    exit 1
fi

# Check if Docker Compose is available
if ! docker compose version &> /dev/null; then
    echo "❌ Docker Compose is not available. Please install Docker Compose first."
    exit 1
fi

# Check if user has Docker permissions
if ! docker ps &> /dev/null; then
    echo "❌ Docker permission denied. Please:"
    echo "   1. Add your user to the docker group: sudo usermod -aG docker $USER"
    echo "   2. Log out and log back in, or run: newgrp docker"
    echo "   3. Or run this script with sudo (not recommended)"
    exit 1
fi

echo "✅ Docker and Docker Compose are installed"
echo

# Check if .env file exists
if [ ! -f .env ]; then
    echo "❌ .env file not found. Please create one based on the example."
    exit 1
fi

echo "✅ Environment file found"
echo

# Start the services
echo "🚀 Starting services with Docker Compose..."
docker compose up -d

echo
echo "⏳ Waiting for services to be ready..."
sleep 10

# Check if services are running
if docker compose ps | grep -q "running"; then
    echo "✅ Services are running!"
    echo
    echo "📊 Service URLs:"
    echo "   • API: http://localhost:8000"
    echo "   • API Documentation: http://localhost:8000/docs"
    echo "   • phpMyAdmin: http://localhost:8080"
    echo
    echo "🔧 Useful commands:"
    echo "   • View logs: docker compose logs -f"
    echo "   • Stop services: docker compose down"
    echo "   • Restart services: docker compose restart"
    echo "   • Test API: ./test_api.sh"
    echo
    echo "🎉 Setup complete! The API is ready to use."
else
    echo "❌ Some services failed to start. Check the logs:"
    docker compose logs
fi
