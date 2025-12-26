# Mattermost ARM64 Docker Image
# Based on remiheens/mattermost-docker-arm releases

FROM debian:bookworm-slim

ARG MATTERMOST_VERSION=11.1.0
ARG TARGETARCH=arm64

ENV MATTERMOST_HOME=/mattermost \
    MM_CONFIG=/mattermost/config/config.json

# Install dependencies
RUN apt-get update && \
    DEBIAN_FRONTEND=noninteractive apt-get install --no-install-recommends -y \
        ca-certificates \
        curl \
        mime-support \
        unrtf \
        wv \
        poppler-utils \
        tidy \
        tzdata && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Create mattermost user and group
RUN groupadd -g 2000 mattermost && \
    useradd -u 2000 -g mattermost -d /mattermost -s /bin/bash mattermost

# Download and install Mattermost
RUN curl -L "https://github.com/remiheens/mattermost-docker-arm/releases/download/v${MATTERMOST_VERSION}/mattermost-v${MATTERMOST_VERSION}-linux-${TARGETARCH}.tar.gz" \
    -o /tmp/mattermost.tar.gz && \
    tar -xzf /tmp/mattermost.tar.gz -C / && \
    rm /tmp/mattermost.tar.gz && \
    mkdir -p /mattermost/data /mattermost/logs /mattermost/config /mattermost/plugins /mattermost/client/plugins && \
    chown -R mattermost:mattermost /mattermost

# Set working directory
WORKDIR /mattermost

# Expose port
EXPOSE 8065

# Set user
USER mattermost

# Health check
HEALTHCHECK --interval=30s --timeout=10s --retries=3 \
    CMD curl -f http://localhost:8065/api/v4/system/ping || exit 1

# Start Mattermost
CMD ["bin/mattermost"]
