ARG ALPINE_VERSION=3.22.1

FROM alpine:${ALPINE_VERSION} AS builder

ARG OPENSTACK_CLIENT_VERSION=8.1.0

RUN \
    apk add \
        jq \
        gcc \
        py3-pip \
        python3-dev musl-dev linux-headers \
    && python3 -m venv /opt/venv \
    && . /opt/venv/bin/activate \
    && pip install --upgrade --no-cache-dir \
        python-openstackclient==${OPENSTACK_CLIENT_VERSION}

FROM alpine:${ALPINE_VERSION}

RUN \
    apk add --no-cache \
        jq \
        python3

COPY --from=builder /opt/venv /opt/venv
ENV PATH="/opt/venv/bin:$PATH"

WORKDIR /openstackclient
