
# YSPTP Docker - Local ARM64 Deployment

## Project

- Upstream: https://github.com/waastudios/ysptp-docker
- Fork: https://github.com/1dok/ysptp-docker
- Deployment branch: arm64-deploy
- Target device:openwrt router
- OS: iStoreOS
- Architecture: linux/arm64

## Network

- Network mode: host
- Python HTTP service: 0.0.0.0:8767
- Node.js engine: 127.0.0.1:18787
- M3U service: http://router:8767/
- Data directory: /app/data

## Docker Image

- Registry: ghcr.io
- Image: ghcr.io/1dok/ysptp-docker
- Architecture: linux/arm64

## Persistent Data

- Host directory: ./data
- Container directory: /app/data

Do not delete the data directory during routine upgrades.

## Update Policy

- main tracks the upstream repository.
- arm64-deploy contains local deployment configuration.
- Review upstream changes before merging.
- Do not automatically deploy to the router.
- Build and publish ARM64 images through GitHub Actions.
- Import the published Docker archive on the router.

## Port Allocation

| Project | HTTP | Node Engine |
|---|---:|---:|
| ysptp-docker | 8767 | 18787 |
| YSP-Yang | 8787 | N/A |
| evanzhanggo/ysp-live | 8768 | 18788 |
| ysp-tmx | 8769 | 18789 |
