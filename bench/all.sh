#!/usr/bin/env bash
set -eu

rg 'model name' /proc/cpuinfo | head -n1
nix --version

bench() {
    target=$1

    # We need to eval normally first or IFDs and similar will break eval.
    nix-instantiate . -A outputs.checks.x86_64-linux.$target &> /dev/null

    echo "Eval times of $target"
    hyperfine "nix-instantiate --quiet --eval --no-eval-cache --json --strict -A outputs.checks.x86_64-linux.$target"
}


bench vm_paperless_sso
bench vm_postgresql_upgrade

# 10 more random benchmarks to see if there's outliers
bench vm_nextcloud_memories_34
bench vm_nextcloud_upgrade_34_35
bench vm_open-webui_basic
bench vm_arr_radarr_sso
bench vm_contracts-databasebackup_borgbackup_failedDump
bench vm_homeassistant_basic
bench vm_deluge_backup
bench vm_arr_readarr_backup
bench vm_postgresql_peerAuth
bench vm_homeassistant_ldap
