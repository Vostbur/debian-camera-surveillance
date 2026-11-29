# Reference architecture

```text
IP camera
  ├── substream ──> Motion capture/detection ──> live endpoint
  └── main stream ─> Motion passthrough ───────> MP4 archive
nginx ──> browser UI (live + archive)
systemd timer ──> retention cleanup
```

This is a validated single-camera pattern, not a complete VMS. Multi-camera expansion needs unique resources and load testing. Choose between a single Motion daemon with multiple camera threads and separate instances only after checking installed package behavior.
