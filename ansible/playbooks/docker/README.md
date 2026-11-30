## Installation

- docker.io # debian

## Configuration

Connection settings (hosts, SSH user, port, private keys) live in **`.env`** instead of being hard-coded in `inventory.ini`.

Example `.env`:

```ini
# Target hosts
DEBIAN_HOST=ip.address
RHEL_HOST=ip.address

# SSH
SSH_USER=root
SSH_PORT=22

# Private keys
SSH_KEY_DEBIAN=~/.ssh/keyname
SSH_KEY_RHEL=~/.ssh/keyname
```

Edit `.env` whenever IPs, user, port, or keys change. The file is gitignored — do not commit it.

## Usage

Run through `run.sh`, which regenerates `inventory.ini` from `.env` and then calls `ansible-playbook`:

### Interactive (recommended)

Run with no arguments — you'll be asked whether to target **debian** or **rhel**, and the script picks the playbook for you:

```bash
./run.sh
# ? Which target do you want to install Docker on?
#   1) debian  (22.51.74.27)
#   2) rhel    (22.51.74.118)
# Enter choice [1|2]: 1
```

### Non-interactive (CI / scripting)

Pass the playbook plus any `ansible-playbook` flags as arguments:

```bash
# specific playbook
./run.sh debian.yml
./run.sh rhel.yaml

# check mode
./run.sh debian.yml --check

# syntax check
./run.sh debian.yml --syntax-check
```

### Old way (still works)

```bash
ansible-playbook -i inventory.ini playbook.yml # run with all server
ansible-playbook -i inventory.ini playbook.yml --check  # check
```

## Files

| File                | Purpose                                                     |
| ------------------- | ----------------------------------------------------------- |
| `.env`              | Connection settings (edit here; gitignored)                 |
| `.gitignore`        | Excludes `.env` from version control                        |
| `inventory.ini.tpl` | Template rendered into `inventory.ini`                      |
| `inventory.ini`     | Auto-generated from `.env` + template (do not edit by hand) |
| `run.sh`            | Renders inventory, then runs `ansible-playbook`             |
| `debian.yml`        | Install Docker on Debian/Ubuntu                             |
| `rhel.yaml`         | Install Docker Engine on RHEL                               |

### REFERENCE

https://gist.github.com/Alevsk/8737d992cae94c6f66e713403234d587
