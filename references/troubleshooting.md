# Troubleshooting

## No reachability
Check PoE/link, switch port, host IP/route, ARP/neighbour entry, camera address/subnet/gateway and firewall. Avoid changing multiple network settings remotely.

## RTSP 401/403
Check credentials locally, Digest/Basic requirement, account live-view permissions, RTSP enabled, URL path and channel number. Never paste credentials into logs/chat.

## RTSP timeout/no frames
Try TCP transport if UDP is blocked/unreliable; check port, camera connection limits, stream URL and FFprobe output.

## No recording
Check mount, target path, service-user permissions, movie output settings, event thresholds and Motion journal. Inspect a completed file with FFprobe.

## High CPU
Identify decode, detection, scaling or transcoding cost. Consider source passthrough where supported; tune detection stream resolution/FPS only after checking detection quality. Benchmark all cameras/viewers.

## Disk fills
Check `df -hT`, `du -xhd1`, active files, mount state and cleanup timer/service. Do not delete manually until largest consumers and retention needs are understood.

## HTML works, video fails
Test upstream locally; inspect nginx location/URI mapping, proxy buffering/timeouts, browser console and nginx error log. Test actual media URL.

## Failure after reboot
Check enabled state, `systemctl status`, `journalctl -u SERVICE -b`, mount dependencies, network-online behavior, config paths and permissions.
