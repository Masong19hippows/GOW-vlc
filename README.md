# Build

This dockerfile builds a container to be used with game-on-whales using the VLC package.

Run:

```bash
docker build -t gow/vlc .
```

Optional base image:

```bash
docker build --build-arg BASE_APP_IMAGE=gow/base-app -t gow/vlc .
```