#!/usr/bin/env bash

set -euo pipefail

GVFS_SERVICES=(
    "gvfs-daemon.service:Virtual filesystem service (main gvfsd + children)"
    "gvfs-metadata.service:File metadata storage (attributes, icons)"
    "gvfs-gphoto2-volume-monitor.service:Camera/phone detection (gphoto2)"
    "gvfs-afc-volume-monitor.service:iOS device detection (Apple File Conduit)"
    "gvfs-mtp-volume-monitor.service:MTP device detection (Android, media players)"
    "gvfs-udisks2-volume-monitor.service:Removable drive monitoring (udisks2)"
)

echo "=== GVFS Autostart Removal ==="
echo "This script manages gvfs systemd user services."
echo "Services are 'static' (D-Bus activated) — can only be masked, not disabled."
echo ""

for entry in "${GVFS_SERVICES[@]}"; do
    IFS=':' read -r service desc <<< "$entry"
    
    status=$(systemctl --user is-active "$service" 2>/dev/null || echo "inactive")
    enabled=$(systemctl --user is-enabled "$service" 2>/dev/null || echo "disabled")
    
    echo "----------------------------------------"
    echo "Service: $service"
    echo "  Description: $desc"
    echo "  Status: $status"
    echo "  Enabled: $enabled"
    echo ""
    echo "Options:"
    echo "  [m] Mask (prevent auto-start)"
    echo "  [s] Stop now (if running)"
    echo "  [b] Both mask and stop"
    echo "  [k] Skip (keep as-is)"
    echo ""
    
    read -rp "Choice [m/s/b/k]: " choice
    choice=${choice,,}
    
    case "$choice" in
        m)
            echo "  Masking $service..."
            systemctl --user mask "$service"
            ;;
        s)
            echo "  Stopping $service..."
            systemctl --user stop "$service"
            ;;
        b)
            echo "  Masking and stopping $service..."
            systemctl --user mask "$service"
            systemctl --user stop "$service"
            ;;
        k|*)
            echo "  Skipping $service"
            ;;
    esac
    echo ""
done

echo "=== Summary ==="
systemctl --user list-unit-files | grep gvfs
echo ""
echo "Done. Run 'systemctl --user daemon-reload' if needed."