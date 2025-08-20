#!/bin/bash
set -e

VERSION="${1:-8.1.0}"

echo "🏗️ Building all OpenStack CLI images..."
echo "📦 Version: $VERSION"
echo "========================================"

# Build Alpine version
echo "🔨 Building Alpine version..."
cd ../alpine
./build.sh latest "$VERSION"

# Build Python Slim version  
echo "🔨 Building Python Slim version..."
cd ../python-slim
./build.sh latest "$VERSION"

echo ""
echo "✅ All images built successfully!"
echo "📦 Images available:"
docker images | grep openstack-cli