#!/bin/bash
set -e

TAG="${1:-latest}"
VERSION="${2:-8.1.0}"
PYTHON_VERSION="${3:-3.12-slim-bookworm}"

docker build \
    --build-arg OPENSTACK_CLIENT_VERSION="$VERSION" \
    --build-arg PYTHON_VERSION="$PYTHON_VERSION" \
    -t "openstack-cli-python:$TAG" \
    -t "openstack-cli-python:$VERSION" \
    .

echo "✅ Built openstack-cli-python:$TAG"
echo "✅ Built openstack-cli-python:$VERSION"