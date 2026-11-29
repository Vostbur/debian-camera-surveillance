---
name: debian-camera-surveillance
description: Safely plan, deploy, troubleshoot and expand IP-camera surveillance systems on Debian.
---
# Agent skill

## Rules
- Work one meaningful command/operation at a time; explain it and wait for output.
- Start read-only. Never guess OS release, software version, stream path, codec, port or disk layout.
- Before edits, state purpose, affected resources, validation and rollback. Back up exact files.
- Explicit approval is required before formatting/partitioning, deleting data, changing firewall/router/routes, replacing firmware, rebooting, disabling remote access or changing authentication.
- Never request or commit passwords/tokens. Avoid secrets in shell history, process arguments, logs and screenshots.
- Make the smallest change; validate before reload/restart; claim success only when output confirms it.
- Distinguish verified facts, general advice and assumptions.

## Discover
Collect Debian release/architecture, CPU/RAM/swap, interfaces/routes, camera model/firmware, RTSP/ONVIF capabilities, services/ports, disks/filesystems/mounts/free space, camera count and retention target. Read-only examples: `cat /etc/os-release`, `ip -br address`, `ip route`, `lsblk -f`, `df -hT`, `free -h`, `systemctl --type=service --state=running`. Redact private identifiers.

## Design and onboarding
Give each camera a stable ID and unique config, target directory, service identity, pidfile, control/stream ports and web path. Estimate aggregate bitrate, network overhead, decode/detection/transcode CPU, write throughput and storage with margin. Choose single Motion daemon with multiple camera threads or separate instances only after checking installed version/package behavior. Separate instances need unique configs, pidfiles, control ports, stream ports and logs.

Onboard one camera at a time: verify link/address; discover documented RTSP/ONVIF/vendor capabilities; verify authentication safely; inspect codec, dimensions, FPS and bitrate with FFprobe; choose detection/live and recording streams; allocate unique resources; test ingest; verify playable recording; measure CPU/RAM/network/disk; enable boot persistence only after tests; confirm existing cameras remain healthy.

## Storage and access
Verify intended mount before recording; prevent silent fallback to root if disk is absent. Never format/repurpose disks without approval. Cleanup only completed files; dry-run first. Restrict Motion control and camera administration. Protect archive with suitable auth/TLS/access controls. Do not port-forward RTSP or camera admin to the Internet. Verify Tailscale ACLs and host firewall.

## Change procedure
Inspect state → backup → minimal edit → syntax test (`nginx -t`, `bash -n`, `systemd-analyze verify`) → reload if safe → inspect status/journal → test live and completed recording → retain rollback.

## Troubleshooting order
Power/link → IP/routing/firewall → authentication/protocol → RTSP → ingest/codec → mount/permissions → nginx/browser → remote access. Change one layer at a time.

## Completion
Existing cameras still work; new camera has unique resources and verified streams; recording plays at expected resolution/FPS; load is acceptable; mount/cleanup are safe; access is restricted; reboot persistence tested if required; rollback exists; no secrets committed.
