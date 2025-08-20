#!/bin/bash
set -e

echo "🧪 Testing Python Slim image..."
docker run --rm openstack-cli-python:latest openstack --version | grep "8.1.0"
docker run --rm openstack-cli-python:latest jq --version
docker run --rm openstack-cli-python:latest bash --version
echo "✅ Python Slim tests passed!"