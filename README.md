# BigBlueButton Docker Deployment Starter

Deployment starter for a BigBlueButton server on Ubuntu 24.04 behind Apache, ISPConfig, Cloudflare, and Let's Encrypt, with handoff notes for Rocket.Chat and Nextcloud integration.

This is a delivery packet template, not a replacement for BigBlueButton's official install documentation. It is meant to make a client deployment auditable: collect host facts, prepare DNS/TLS/proxy settings, install the official Docker stack, run smoke checks, and leave clear handoff notes.

## Target Scenario

- Ubuntu 24.04 server
- BigBlueButton installed from the official Docker stack
- Apache reverse proxy in front of the service
- Cloudflare DNS with proxy/TLS settings verified
- ISPConfig present on the host
- Optional Rocket.Chat and Nextcloud integration notes
- English or Spanish handoff document

## Files

- `scripts/preflight.sh` checks OS, CPU, memory, ports, DNS, Cloudflare hints, and existing Apache/ISPConfig processes.
- `scripts/install-bbb-docker.sh` installs Docker dependencies and prepares the official BigBlueButton Docker repository.
- `apache/bigbluebutton-vhost.conf` is a reverse-proxy vhost template for Apache.
- `cloudflare/dns-checklist.md` lists DNS, proxy, and TLS settings to verify before installation.
- `docs/rocketchat-nextcloud-integration.md` records the integration points and validation steps.
- `docs/handoff-checklist.md` is the final client-facing completion checklist.

## Quick Start

Run the preflight first:

```bash
sudo bash scripts/preflight.sh bbb.example.com
```

Prepare the Docker stack:

```bash
sudo bash scripts/install-bbb-docker.sh bbb.example.com admin@example.com
```

Then copy the Apache template, replace the placeholders, enable the site, and run the handoff checks.

## Delivery Boundaries

The actual production deployment should be performed on the client's server with real domain, DNS, firewall, Cloudflare, and SSL state visible. Do not guess TURN/STUN, SMTP, branding, recording, or LMS secrets. Record every value in the handoff checklist.
