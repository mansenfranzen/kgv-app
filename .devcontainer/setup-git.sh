#!/usr/bin/env bash
set -euo pipefail

CRED_DIR="/home/vscode/.devcontainer-creds"
CRED_FILE="${CRED_DIR}/git-credentials"
export GIT_CONFIG_GLOBAL="${CRED_DIR}/gitconfig"
export GIT_CONFIG_NOSYSTEM=1

# Berechtigungen für das gemountete Volume setzen (Docker legt Volumes oft als root an)
sudo chown -R vscode:vscode "${CRED_DIR}"
mkdir -p "${CRED_DIR}/gh"
chmod 700 "${CRED_DIR}" "${CRED_DIR}/gh"
touch "${CRED_FILE}"
chmod 600 "${CRED_FILE}"

# Nur die Identität aus der vom Host kopierten Konfiguration übernehmen.
if [ ! -e "${GIT_CONFIG_GLOBAL}" ] && [ -f "${HOME}/.gitconfig" ]; then
  for key in user.name user.email; do
    status=0
    value=$(git config --file "${HOME}/.gitconfig" --includes --get "${key}") || status=$?
    if [ "${status}" -eq 0 ]; then
      git config --global "${key}" "${value}"
    elif [ "${status}" -ne 1 ]; then
      exit "${status}"
    fi
  done
fi

git config --global --replace-all credential.helper "store --file=${CRED_FILE}"

echo "Git-Konfiguration isoliert:"
echo "  User:  $(git config --global user.name || echo 'nicht gesetzt') <$(git config --global user.email || echo 'nicht gesetzt')>"
echo "  Store: $(git config --global --get-all credential.helper | grep -v '^$' || true)"