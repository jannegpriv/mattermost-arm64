# Mattermost ARM64 Docker Image

Docker image for running Mattermost on ARM64 architecture (Raspberry Pi, Apple Silicon, etc.)

## Overview

This repository builds Docker images for Mattermost using the ARM64 binaries from [remiheens/mattermost-docker-arm](https://github.com/remiheens/mattermost-docker-arm).

## Usage

```bash
docker pull ghcr.io/jannegpriv/mattermost-arm64:latest
```

Or with a specific version:

```bash
docker pull ghcr.io/jannegpriv/mattermost-arm64:11.1.0
```

## Kubernetes Deployment

```yaml
image: ghcr.io/jannegpriv/mattermost-arm64:11.1.0
```

## Building Locally

```bash
docker build --build-arg MATTERMOST_VERSION=11.1.0 -t mattermost-arm64:11.1.0 .
```

## Environment Variables

All standard Mattermost environment variables are supported. See [Mattermost documentation](https://docs.mattermost.com/configure/configuration-settings.html).

## Versions

Images are built automatically when new releases are available from remiheens/mattermost-docker-arm.

## License

Mattermost is licensed under the MIT license. See [Mattermost License](https://github.com/mattermost/mattermost-server/blob/master/LICENSE.txt).
