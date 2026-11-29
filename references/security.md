# Security baseline

Use unique strong passwords and least-privilege recording accounts. Never commit passwords, credential-bearing RTSP URLs, tokens, keys, certificates, private config backups, real IPs, hostnames, MACs, serials, disk UUIDs, footage, snapshots, logs or tailnet identifiers. Avoid secrets in process arguments, shell history, logs and chat. Rotate any credential that may have been exposed; deleting it in a later commit does not remove it from Git history.

Isolate cameras where practical; permit only required recorder-to-camera traffic. Do not port-forward RTSP, camera administration, Motion control or archive directories to the Internet. Restrict remote access with VPN/tailnet ACLs and host firewall. Limit recording access, define retention and consider privacy/notice requirements.
