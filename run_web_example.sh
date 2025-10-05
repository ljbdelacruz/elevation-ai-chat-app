#!/bin/bash

# Elevate AI Client App - Web Example Runner
# This script runs the web example in development mode

set -e  # Exit on error

echo "🚀 Starting Elevate AI Client App Web Example..."
echo ""

# Setup Flutter/FVM paths (from user rules)
echo "📦 Setting up Flutter environment..."
export PATH="$PATH":"$HOME/.pub-cache/bin"
dart pub global activate fvm 2>/dev/null || true
echo ""

# Navigate to example directory
cd "$(dirname "$0")/example"

# Check if .env exists, if not copy from .env.example
if [ ! -f ".env" ]; then
    echo "⚙️  .env file not found. Copying from .env.example..."
    if [ -f ".env.example" ]; then
        cp .env.example .env
        echo "✅ .env file created. Please update it with your configuration."
        echo ""
    else
        echo "⚠️  Warning: .env.example not found. Continuing without .env file."
        echo ""
    fi
fi

# Get dependencies
echo "📥 Getting Flutter dependencies..."
flutter pub get
echo ""

# Check for available browsers
echo "🌐 Checking available browsers..."
flutter devices | grep -E "chrome|web-server|edge|safari" || true
echo ""

# Run the web app
echo "🎯 Launching web app on web-server..."
echo "   Access it at: http://localhost:8080"
echo "   You can add URL parameters like:"
echo "   http://localhost:8080/?integrationKey=1234&partnerCustomerId=1ee"
echo ""

flutter run -d web-server --web-port=8080
