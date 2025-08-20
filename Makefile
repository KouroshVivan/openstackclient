.PHONY: build-alpine build-python build-all test push clean

DOCKER_ORG = ghcr.io/kouroshvivan
VERSION = 8.1.0

build-alpine:
	@cd alpine && ./build.sh $(VERSION)

build-python:
	@cd python-slim && ./build.sh $(VERSION)

build-all: build-alpine build-python

test:
	@cd alpine && ./test.sh
	@cd python-slim && ./test.sh

push:
	docker push $(DOCKER_ORG)/openstack-cli-alpine:$(VERSION)
	docker push $(DOCKER_ORG)/openstack-cli-python:$(VERSION)
	docker push $(DOCKER_ORG)/openstack-cli-alpine:latest
	docker push $(DOCKER_ORG)/openstack-cli-python:latest

clean:
	docker rmi -f $$(docker images -q openstack-cli-*) 2>/dev/null || true