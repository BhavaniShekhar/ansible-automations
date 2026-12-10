mkdir -p /root/.ssh
[ -f /root/.ssh/id_ed25519 ] || ssh-keygen -t ed25519 -N "" -f /root/.ssh/id_ed25519
PUBKEY=$(cat /root/.ssh/id_ed25519.pub)

cat <<EOF > /root/docker-compose.yml
services:
  node-1:
    image: ubuntu:24.04
    container_name: node-1
    hostname: node-1
    command: >
      bash -c "apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y openssh-server python3 &&
      mkdir -p /run/sshd /root/.ssh && chmod 700 /root/.ssh &&
      echo '$PUBKEY' > /root/.ssh/authorized_keys && chmod 600 /root/.ssh/authorized_keys &&
      sed -i 's/^#\?PermitRootLogin.*/PermitRootLogin yes/' /etc/ssh/sshd_config &&
      exec /usr/sbin/sshd -D"
    ports:
      - "2221:22"
    networks:
      - ansible_net

  node-2:
    image: ubuntu:24.04
    container_name: node-2
    hostname: node-2
    command: >
      bash -c "apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y openssh-server python3 &&
      mkdir -p /run/sshd /root/.ssh && chmod 700 /root/.ssh &&
      echo '$PUBKEY' > /root/.ssh/authorized_keys && chmod 600 /root/.ssh/authorized_keys &&
      sed -i 's/^#\?PermitRootLogin.*/PermitRootLogin yes/' /etc/ssh/sshd_config &&
      exec /usr/sbin/sshd -D"
    ports:
      - "2222:22"
    networks:
      - ansible_net

  node-3:
    image: ubuntu:24.04
    container_name: node-3
    hostname: node-3
    command: >
      bash -c "apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y openssh-server python3 &&
      mkdir -p /run/sshd /root/.ssh && chmod 700 /root/.ssh &&
      echo '$PUBKEY' > /root/.ssh/authorized_keys && chmod 600 /root/.ssh/authorized_keys &&
      sed -i 's/^#\?PermitRootLogin.*/PermitRootLogin yes/' /etc/ssh/sshd_config &&
      exec /usr/sbin/sshd -D"
    ports:
      - "2223:22"
    networks:
      - ansible_net

networks:
  ansible_net:
    driver: bridge
EOF