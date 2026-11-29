# Hikvision / HiWatch notes

These are family-level observations, not guarantees for every model/firmware.

RTSP is common; ONVIF support and profiles vary. Hikvision-family devices may expose ISAPI over HTTP(S), with endpoint/auth behavior dependent on firmware. SADP can assist discovery on a local network. Older web interfaces may require legacy browser components; isolate such environments and do not weaken the host browser.

Some models use paths like `/Streaming/Channels/<channel>` for main/sub streams. Verify exact path and numbering from the device documentation/UI. Digest authentication may be required. Create a dedicated least-privilege recording account and change defaults.

Validated reference: HiWatch DS-I458 used H.264 640×360 substream for live/detection and H.264 2560×1440 main stream for recording. Motion 4.7.0 wrote MP4 using passthrough. Verify firmware, path, bitrate and behavior on every device. Do not update firmware merely to fix a legacy browser UI.
