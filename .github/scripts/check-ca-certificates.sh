#!/usr/bin/env bash
set -euo pipefail

ca_dir="/usr/local/share/ca-certificates"
sentinel="${1:-}"

if [[ ! -d "${ca_dir}" || -L "${ca_dir}" ]]; then
  echo "::error::${ca_dir} must exist as a directory after nothing-but-nix (#69)"
  exit 1
fi

if [[ -n "${sentinel}" ]]; then
  sentinel_path="${ca_dir}/${sentinel}"
  if [[ ! -f "${sentinel_path}" ]]; then
    echo "::error::Pre-existing file ${sentinel_path} was not preserved across the purge (#69)"
    exit 1
  fi
  sudo rm -f "${sentinel_path}"
fi

if ! sudo update-ca-certificates; then
  echo "::error::update-ca-certificates failed after nothing-but-nix (#69)"
  exit 1
fi

echo "${ca_dir} is intact and update-ca-certificates succeeded"
