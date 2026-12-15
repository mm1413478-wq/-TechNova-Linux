
set -Eeuo pipefail

readonly COMPANY_ROOT="${COMPANY_ROOT:-/srv/technova}"
readonly COMMON_GROUP="employees"

log() { printf '[INFO] %s\n' "$*"; }
die() { printf '[ERROR] %s\n' "$*" >&2; exit 1; }

[[ "${EUID}" -eq 0 ]] || die "Run this script with sudo or as root."
for command_name in useradd groupadd usermod id getent install; do
  command -v "$command_name" >/dev/null || die "Required command not found: ${command_name}"
done

declare -A TEAM_USERS=(
  [frontend]="sara"
  [backend]="ahmed"
  [ai]="nour"
  [devops]="omar"
  [design]="mariam"
)

ensure_group() {
  local group_name="$1"
  if getent group "$group_name" >/dev/null; then
    log "Group already exists: ${group_name}"
  else
    groupadd "$group_name"
    log "Created group: ${group_name}"
  fi
}

ensure_group "$COMMON_GROUP"
for team in "${!TEAM_USERS[@]}"; do
  ensure_group "$team"
done

for team in "${!TEAM_USERS[@]}"; do
  username="${TEAM_USERS[$team]}"
  if id "$username" >/dev/null 2>&1; then
    log "User already exists: ${username}"
  else

    useradd --create-home --shell /bin/bash --gid "$COMMON_GROUP" "$username"
    log "Created user: ${username}"
  fi

  usermod --append --groups "$team" "$username"
  log "Assigned ${username} to ${team}"
done

for team in "${!TEAM_USERS[@]}"; do
  directory="${COMPANY_ROOT}/${team}"
  install -d -o root -g "$team" -m 2770 "$directory"
  log "Prepared ${directory} (owner root:${team}, mode 2770)"
done

printf '\nTask 1 summary (id output):\n'
for username in "${TEAM_USERS[@]}"; do
  id "$username"
done

cat <<'NOTICE'

Next steps:
  1. Set passwords interactively, for example: sudo passwd sara
  2. Test team access using accounts from different teams.
  3. Read task1-users/README.md for the account/group mapping and commands.
NOTICE
