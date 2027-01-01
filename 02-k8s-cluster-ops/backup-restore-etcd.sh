#!/usr/bin/env bash
set -euo pipefail

ACTION="${1:-backup}"
SNAPSHOT_PATH="${2:-/var/backups/etcd-snapshot.db}"
RESTORE_DIR="${3:-/var/lib/etcd-restore}"

PKI_DIR="/etc/kubernetes/pki/etcd"
CACERT="${PKI_DIR}/ca.crt"
CERT="${PKI_DIR}/server.crt"
KEY="${PKI_DIR}/server.key"
ENDPOINTS="https://127.0.0.1:2379"

case "$ACTION" in
  backup)
    sudo mkdir -p "$(dirname "$SNAPSHOT_PATH")"
    sudo ETCDCTL_API=3 etcdctl snapshot save "$SNAPSHOT_PATH" \
      --endpoints="$ENDPOINTS" \
      --cacert="$CACERT" \
      --cert="$CERT" \
      --key="$KEY"
    sudo ETCDUTL_API=3 etcdutl snapshot status "$SNAPSHOT_PATH" --write-out=table
    ;;
  restore)
    sudo rm -rf "$RESTORE_DIR"
    sudo ETCDUTL_API=3 etcdutl snapshot restore "$SNAPSHOT_PATH" \
      --data-dir="$RESTORE_DIR"
    echo "Snapshot restaurado en ${RESTORE_DIR}. Ajustar hostPath en /etc/kubernetes/manifests/etcd.yaml para activar."
    ;;
  *)
    echo "Uso: $0 {backup|restore} [ruta_snapshot] [directorio_restore]" >&2
    exit 1
    ;;
esac
