#!/bin/bash
# Runs once after DietPi first-boot setup completes.
# Installs salt-minion and registers it with the Salt master.
set -euo pipefail

curl -fsSL https://bootstrap.saltproject.io | sh -s -- -A "${SALT_MASTER_IP}"

cat >> /etc/salt/minion <<EOF
id: ${SALT_MINION_ID}
EOF

systemctl enable --now salt-minion
