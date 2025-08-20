#!/bin/bash
set -e

TAG="${1:-latest}"
VERSION="${2:-8.1.0}"
ALPINE_VERSION="${3:-edge}"

docker build \
    --build-arg OPENSTACK_CLIENT_VERSION="$VERSION" \
    --build-arg ALPINE_VERSION="$ALPINE_VERSION" \
    -t "openstack-cli-alpine:$TAG" \
    -t "openstack-cli-alpine:$VERSION" \
    .

echo "✅ Built openstack-cli-alpine:$TAG"
echo "✅ Built openstack-cli-alpine:$VERSION"