#!/bin/bash
set -e

OUT="$HOME/homelab/homelab-specs.md"
mkdir -p "$(dirname "$OUT")"

section() {
    local title="$1"
    shift
    echo "## $title"
    echo '```'
    "$@" || echo "(command failed)"
    echo '```'
    echo
}

{
    echo "# Homelab specs - $(date '+%Y-%m-%d %H:%M')"
    echo

    section "Machine"          hostnamectl
    section "Memory"           free -h
    section "Disk space"       df -h /
    section "CPU cores"        nproc
    section "Docker projects"  docker compose ls
    section "Containers"       docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"
    section "Tailscale"        tailscale status
} > "$OUT"

echo "Saved to $OUT"