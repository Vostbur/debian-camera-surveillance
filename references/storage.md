# Storage and retention

For constant average bitrate: `GB/day ≈ bitrate_Mbps × 10.8` (decimal GB, one stream, 24h). Sum streams and add margin for VBR peaks, container/filesystem overhead and headroom. Measure actual files.

Use dedicated filesystems and stable UUID/label mounts. Verify with `findmnt`; ensure service-user permissions. Prevent silent writes to root if data disk is absent (mount dependencies/preflight). Never format/repartition/repurpose without confirming disk identity/content and obtaining approval. Independent filesystems are simple to recover; RAID/pooling/LVM require explicit trade-off and recovery design.

Cleanup only closed recordings; exclude active/temp files. Use minimum age, low-water and target thresholds, dry-run, logs and a no-eligible-file failure path. Test with dummy files in a disposable directory. A recording disk is not a backup. Keep physical disk/filesystem details in private inventory.
