# nginx live and archive delivery

nginx can serve static UI and proxy live streams or archive requests. URI mapping depends on `root`, `alias` and trailing slashes in `proxy_pass`; test exact paths rather than assuming a successful HTML response proves video works.

Do not expose camera administration or Motion webcontrol to untrusted networks. Protect archive paths with authentication/access controls; consider TLS; disable public directory listings; keep secrets outside document root.

Change procedure: back up site config → edit one file → `nginx -t` → reload only if test passes → inspect service/error log → test UI, live stream and actual MP4 locally → test LAN/VPN separately.
