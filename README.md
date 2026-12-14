# Build

This dockerfile builds a container to be used with game-on-whales using the VLC package.

Image for wolf config:

```bash
ghcr.io/masong19hippows/gow-vlc:latest
```

Local build:

```bash
docker build -t gow/vlc .
```

Optional base image:

```bash
docker build --build-arg BASE_APP_IMAGE=gow/base-app -t gow/vlc .
```