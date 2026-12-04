# Homelab

My self-hosted homelab: Docker Compose configs, scripts and notes for Immich, Paperless and more.

## Hardware
- Beelink SER9 mini PC
- 16 threads, 20 GB RAM, 1 TB NVMe
- Linux Mint 22.3

## Services
| App       | What it does        | Port | Folder        |
|-----------|---------------------|------|---------------|
| Immich    | Photo library       | 2283 | `immich/`     |
| Paperless | Document archive    | 8000 | `paperless/`  |

Each app runs with Docker Compose from its own folder:

```bash
cd immich
docker compose up -d
```

Passwords live in each folder's `.env` file, which is git-ignored.

## Remote access
Tailscale is installed on the host. Apps are reachable at `http://<tailscale-ip>:<port>`.

## Scripts
- `scripts/get-homelab-specs.sh` saves a snapshot of the system (hardware, disk, containers, Tailscale) to `homelab-specs.md`, which is git-ignored.

## Next steps
- [ ] Set up backups