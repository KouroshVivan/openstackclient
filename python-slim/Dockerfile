ARG PYTHON_TAG=3.12-slim-bookworm

FROM python:${PYTHON_TAG}
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        jq \
        python3-openstackclient \
    && apt-get purge -y --auto-remove build-essential \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /openstackclient
CMD ["bash"]