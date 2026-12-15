#!/usr/bin/env bash
# Prints a comma-separated list of hostnames (ansible-playbook --limit style)
# for which host keys under host-ssh-keys/ changed.
#
# Only changes that are NOT staged for commit are considered (unstaged
# modifications/deletions + untracked files). Files whose only changes are
# already staged (`git add`-ed) are ignored.
#
# Example:
#   ansible-playbook site.yml --limit "$(./public-roles/ca-signed-ssh-host-keys/ansible_run_for_hosts_with_changed_host_keys.sh)"

set -euo pipefail

REPO_ROOT="$(git rev-parse --show-toplevel)"
HOST_KEYS_DIR="host-ssh-keys"

cd "$REPO_ROOT"

changed_paths="$( { git diff --name-only -- "$HOST_KEYS_DIR/"
                    git ls-files --others --exclude-standard -- "$HOST_KEYS_DIR/"
                  } 2>/dev/null )"

hostnames="$(
  printf '%s\n' "$changed_paths" \
    | sed -n "s|^${HOST_KEYS_DIR}/\([^/]\{1,\}\)/.*|\1|p" \
    | sort -u \
    | paste -sd, -
)"

if [[ -z "$hostnames" ]]; then
  echo "No changed host keys found in ${HOST_KEYS_DIR}/" >&2
  exit 1
fi

printf '%s\n' "$hostnames"
