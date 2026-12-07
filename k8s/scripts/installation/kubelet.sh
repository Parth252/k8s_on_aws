#!/bin/bash
set -euo pipefail
K8s_VERSION="$1"
echo "============================================================="
echo "starting kubelet installation"

curl -LO https://dl.k8s.io/release/$K8s_VERSION/bin/linux/amd64/kubelet
install -o root -g root -m 0755 kubelet /usr/local/bin/kubelet
systemctl enable --now kubelet

echo "kubelet installation completed"