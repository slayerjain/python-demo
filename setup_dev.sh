#!/bin/bash

echo "=== Python REST API Development Setup ==="
echo

# Check if Python is installed
if ! command -v python3 &> /dev/null; then
    echo "❌ Python 3 is not installed. Please install Python 3.11+ first."
    exit 1
fi

echo "✅ Python 3 is installed"

# Check if pip is installed
if ! command -v pip &> /dev/null; then
    echo "❌ pip is not installed. Please install pip first."
    exit 1
fi

echo "✅ pip is installed"
echo

# Create virtual environment if it doesn't exist
if [ ! -d "venv" ]; then
    echo "📦 Creating virtual environment..."
    python3 -m venv venv
fi

# Activate virtual environment
echo "🔄 Activating virtual environment..."
source venv/bin/activate

# Install dependencies
echo "📚 Installing dependencies..."
pip install -r requirements.txt

echo
echo "⚠️  IMPORTANT: You need to set up MySQL database manually for development."
echo "   Update the DATABASE_URL in .env file to point to your MySQL instance."
echo
echo "   Example for local MySQL:"
echo "   DATABASE_URL=mysql+pymysql://username:password@localhost:3306/myapp"
echo
echo "🚀 To start the development server:"
echo "   source venv/bin/activate"
echo "   uvicorn app.main:app --reload --host 0.0.0.0 --port 8000"
echo
echo "📊 Once running, access:"
echo "   • API: http://localhost:8000"
echo "   • API Documentation: http://localhost:8000/docs"
echo
echo "🎉 Development setup complete!"
