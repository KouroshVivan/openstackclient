#!/bin/bash
set -e

echo "🧪 Testing Alpine image..."
docker run --rm openstack-cli-alpine:latest openstack --version | grep "8.1.0"
docker run --rm openstack-cli-alpine:latest jq --version
echo "✅ Alpine tests passed!"