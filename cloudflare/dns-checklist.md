# Cloudflare DNS Checklist

Use this checklist before changing BigBlueButton services.

## DNS

- `bbb.example.com` resolves to the server IPv4 address.
- Remove stale `AAAA` records if the server does not have working IPv6.
- Keep TTL low during deployment.

## Proxy Mode

- For first SSL issue and media testing, set the DNS record to DNS only.
- After the service is healthy, test Cloudflare proxied mode if the client requires it.
- If proxied mode breaks WebSocket or media behavior, keep the conferencing subdomain DNS only.

## SSL/TLS

- Cloudflare SSL/TLS mode should be Full strict after the Let's Encrypt certificate is issued.
- Do not use Flexible SSL for BigBlueButton.
- Confirm HSTS or redirect rules do not create loops through Apache.

## Firewall

- Allow HTTP and HTTPS from the public internet.
- Confirm BigBlueButton media port requirements against the final Docker configuration.
- Record any provider firewall, UFW, or iptables rule changes in the handoff checklist.
