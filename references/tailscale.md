# Tailscale remote access

Use Tailscale for private access without exposing camera ports publicly. Install/authenticate using current official Debian instructions. Verify node status, tailnet identity, ACLs/grants, host firewall, service bind address and listening port.

Do not advertise subnet routes unless required and understood. Do not expose camera admin or Motion control simply because the host is on a tailnet. Test from another tailnet device and from LAN. Never commit tailnet IPs, auth keys, device names or ACL secrets.

Troubleshoot peer connectivity → route selection → host firewall → service bind/listener → nginx proxy → application access control.
