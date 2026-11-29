# Validated example: Debian + HiWatch DS-I458

One working single-camera installation; private addresses, credentials, disk UUIDs and host identifiers omitted.

Components: Debian amd64 low-power Intel Atom-class host, 4 GB RAM; HiWatch DS-I458; Motion 4.7.0; FFmpeg; nginx; Tailscale; dedicated ext4 recording filesystem under `/srv/video`.

Substream: H.264 640×360 at 20 FPS for live/detection. Main stream: H.264 2560×1440 at 20 FPS for recording. Motion movie passthrough produced MP4; FFprobe confirmed H.264 2560×1440 at 20 FPS. nginx served UI, live proxy and archive playback; LAN and Tailscale access were tested. systemd timer ran free-space-based cleanup of old completed MP4 files.

Motion CPU was observed around 16% during the tested workload; system CPU remained mostly idle. This is a point-in-time observation, not a capacity guarantee.

Limitations: only one camera validated; thresholds are scene-specific; cleanup is free-space based, not strict day-count retention; no formal alerting stack; multi-camera scaling untested. A minor 360/352 configured-height mismatch existed in one working setup; do not copy blindly. Legacy camera UI was accessed in isolated Wine/old-browser environment; firmware update was not needed for that workaround.

Reproduce only by following the skill and current vendor docs. Verify actual stream paths, firmware, auth, codec and bitrate. Do not copy private configs.
