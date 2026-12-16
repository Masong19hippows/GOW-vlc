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

Recomended wolf config:

````bash
        [[profiles.apps]]
        icon_png_path = 'icons/playstation.png'
        title = 'VLC'

        [profiles.apps.runner]
        base_create_json = '''{
  "HostConfig": {
    "IpcMode": "host",
    "Privileged": false,
    "CapAdd": ["NET_RAW", "MKNOD", "NET_ADMIN"],
    "DeviceCgroupRules": ["c 13:* rmw", "c 244:* rmw"]
  }
}
'''
        devices = [ '<YOURDEVICE>:<YOURDEVICE>' ]
        env = [ 'RUN_SWAY=1', 'VLC_URL=<YOUR URL>', 'VLC_STARTUP_FLAGS=--fullscreen --qt-minimal-view --no-qt-fs-controller', 'GOW_REQUIRED_DEVICES=/dev/input/* /dev/dri/* /dev/nvidia*' ]
        image = 'ghcr.io/masong19hippows/gow-vlc:latest'
        mounts = [ '/mnt/share/local:/mnt/share/local', '/home/mason/doc/wolf/wolf/swayconfig:/cfg/sway/config' ]
        name = 'WolfVLC'
        ports = []
        type = 'docker'
````

Replace devices with path to your device if using a capture card/camera. Ex: /dev/video0. URL for camera is v4l2://<DEVICE>