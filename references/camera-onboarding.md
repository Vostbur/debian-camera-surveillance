# Camera onboarding

Assign stable ID and address; record model, firmware and recovery method privately. Confirm PoE budget, switch link, routing, clock/NTP.

Discover RTSP port/path, auth scheme, main/sub paths, codec, dimensions, FPS, bitrate mode, keyframe interval, audio, ONVIF profiles/events and vendor API. Do not assume ONVIF or universal channel numbering.

Inspect streams with FFprobe using a credential-safe method. Never put passwords in shell history, process arguments, logs or chat. Example with redaction:
```bash
ffprobe -v error -rtsp_transport tcp -show_entries stream=codec_name,width,height,r_frame_rate,avg_frame_rate,bit_rate -of default=noprint_wrappers=1 'rtsp://USER:REDACTED@CAMERA_HOST:554/STREAM_PATH'
```

Test one stream; verify orientation, timestamps and stability; record a completed sample; inspect it with FFprobe; test archive playback; measure resource use; test restart; confirm existing cameras remain healthy.
