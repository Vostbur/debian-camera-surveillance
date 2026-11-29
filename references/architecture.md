# Architecture

Layers: camera (sensor/encoder/RTSP/ONVIF) → ingest (Motion/FFmpeg) → storage (filesystem/retention) → presentation (live/archive/nginx) → access (LAN/VPN/firewall/auth) → operations (systemd/logs/monitoring/backups).

Use a stable camera ID such as `entrance`; allocate unique config paths, recording directory, service identity, pidfile, control port, stream port and web path.

Motion may support multiple camera threads in one daemon; separate instances can improve isolation but need unique config, pidfile, control/stream ports and logs. Choose only after checking the installed version and package unit. A common stream design uses substream for live/detection and main stream for archive; verify support and actual stream properties. Passthrough avoids re-encoding when supported but still uses network, CPU and disk I/O.

Prefer camera isolation/VLAN where practical. Allow only required recorder-to-camera flows. Serve users through LAN/VPN; do not expose camera ports directly to the Internet.
