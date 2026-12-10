#!/usr/bin/env bash
set -euo pipefail
# This script generates an Ansible inventory file and configuration file for the specified Docker containers.
# It also installs Ansible on the host machine if it is not already installed.

CONTAINERS=("node-1" "node-2" "node-3")
INVENTORY_FILE="/root/inventory.ini"
ANSIBLE_CFG_FILE="/root/ansible.cfg"
SSH_KEY_FILE="/root/.ssh/id_ed25519"

{
echo "[web]"
for name in "${CONTAINERS[@]}"; do
host_port=$(docker inspect \
  --format '{{(index (index .NetworkSettings.Ports "22/tcp") 0).HostPort}}' \
  "$name" 2>/dev/null || true)

container_ip=$(docker inspect \
  --format '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' \
  "$name" 2>/dev/null || true)

if [[ -z "$host_port" ]]; then
  echo "Error: Could not resolve published port 22/tcp for container '$name'." >&2
  exit 1
fi

echo "${name} ansible_host=127.0.0.1 ansible_port=${host_port} container_ip=${container_ip}"
done

echo ""
echo "[all:vars]"
echo "ansible_connection=ssh"
echo "ansible_user=root"
echo "ansible_ssh_private_key_file=${SSH_KEY_FILE}"
echo "ansible_python_interpreter=/usr/bin/python3"
} > "$INVENTORY_FILE"

cat <<CFG > "$ANSIBLE_CFG_FILE"
[defaults]
inventory         = $INVENTORY_FILE
host_key_checking = False
force_color       = True
forks             = 3
CFG

echo "Generated $INVENTORY_FILE:"
cat "$INVENTORY_FILE"

echo ""
echo "Generated $ANSIBLE_CFG_FILE:"
cat "$ANSIBLE_CFG_FILE"

echo ""
echo "Installing Ansible..."
sudo apt install software-properties-common
sudo add-apt-repository --yes --update ppa:ansible/ansible
sudo apt install ansible -y