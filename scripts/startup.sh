#!/bin/bash
set -e

source /opt/gow/launch-comp.sh
launcher /usr/bin/vlc ${VLC_STARTUP_FLAGS} --network-caching=20 --live-caching=20 --file-caching=20 ${VLC_URL}