# Motion and FFmpeg

Motion captures streams, performs motion detection and writes media; FFmpeg/FFprobe inspect and validate streams/files. Directives and capabilities vary by version/build: use the installed sample config and man page.

Back up before edits. Give instances unique config, pidfile, control port, stream port, log and target directory. Keep webcontrol on localhost unless protected by a deliberate access-control design.

Passthrough can avoid video re-encoding and reduce CPU, but verify output container, timestamps, keyframes and playback. It does not eliminate network or disk I/O. If transcoding is needed, benchmark all intended cameras at target resolution/FPS.

Validate service status/logs, source stream with FFprobe, completed recording with FFprobe, and CPU/RAM/network/disk under sustained load. A daemon starting successfully does not prove recordings are valid.
