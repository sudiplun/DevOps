#!/usr/bin/env bash
# Generate inventory.ini from .env, then run ansible-playbook.
# Interactive mode (no args): asks whether to target debian or rhel.
# Non-interactive mode: pass playbook + ansible-playbook flags as arguments.
set -euo pipefail

cd "$(dirname "$0")"

for cmd in envsubst ansible-playbook; do
    command -v "$cmd" >/dev/null 2>&1 || { echo "Missing required command: $cmd" >&2; exit 1; }
done

[[ -f .env ]] || { echo "Missing .env in $(pwd)" >&2; exit 1; }
[[ -f inventory.ini.tpl ]] || { echo "Missing inventory.ini.tpl in $(pwd)" >&2; exit 1; }

# Export vars so envsubst can see them
set -a
. ./.env
set +a

# Render to a temp file so a failed render never leaves a broken inventory.ini
tmp="$(mktemp inventory.ini.XXXXXX)"
trap 'rm -f "$tmp"' EXIT
envsubst < inventory.ini.tpl > "$tmp"
mv -f "$tmp" inventory.ini
trap - EXIT

PLAYBOOK=""

if [[ $# -gt 0 ]]; then
    # Non-interactive: first arg is the playbook, rest are ansible-playbook flags
    PLAYBOOK="$1"
    shift
else
    echo "Which target do you want to install Docker on?"
    echo "  1) debian"
    echo "  2) rhel"
    echo
    read -rp "Enter choice [1|2]: " choice

    case "$choice" in
        1|debian|debian.yml)
            PLAYBOOK="debian.yml"
            ;;
        2|rhel|rhel.yaml|rhel.yml)
            PLAYBOOK="rhel.yaml"
            ;;
        *)
            echo "Invalid choice: '$choice'" >&2
            exit 1
            ;;
    esac
fi

if [[ ! -f "$PLAYBOOK" ]]; then
    echo "Playbook not found: $PLAYBOOK" >&2
    exit 1
fi

# ${@+"$@"} avoids "unbound variable" errors on bash < 4.4 when no flags are passed
ansible-playbook -i inventory.ini "$PLAYBOOK" ${@+"$@"}
