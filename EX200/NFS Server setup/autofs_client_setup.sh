#!/bin/bash
set -e

# Check for root
if [ "$EUID" -ne 0 ]; then
  echo "❌ Please run as root."
  exit 1
fi

# ====== CONFIGURATION ======
NFS_SERVER="192.168.0.10"             # ← Change to your NFS server IP or hostname
SHARE_ROOT="shared"                   # Shared directory on server
AUTOFS_BASE="/shared"                 # Local AutoFS mount base
AUTOFS_USER="autofs01"
AUTOFS_GROUP="autofsusers"
AUTOFS_HOME="$AUTOFS_BASE/$AUTOFS_USER"
AUTOFS_PASS="autofs01"

echo "✅ Installing required packages..."
yum install -y autofs nfs-utils

echo "✅ Creating user and group..."
groupadd -f "$AUTOFS_GROUP"
useradd -d "$AUTOFS_HOME" -g "$AUTOFS_GROUP" "$AUTOFS_USER" || echo " User may already exist"
echo "$AUTOFS_PASS" | passwd --stdin "$AUTOFS_USER"

echo "✅ Configuring /etc/auto.master..."
grep -q "^$AUTOFS_BASE" /etc/auto.master || echo "$AUTOFS_BASE /etc/auto.shared" >> /etc/auto.master

echo "✅ Writing /etc/auto.shared map file..."
cat <<EOF > /etc/auto.shared
$AUTOFS_USER -rw,soft,intr $NFS_SERVER:/$SHARE_ROOT/$AUTOFS_USER
EOF

chmod 644 /etc/auto.shared

echo "✅ Restarting AutoFS service..."
systemctl daemon-reexec
systemctl restart autofs
systemctl enable autofs

echo "✅ Testing AutoFS mount..."
su - "$AUTOFS_USER" -c "ls $AUTOFS_HOME && pwd"

echo "✅ Showing mounted NFS shares:"
mount | grep "$AUTOFS_HOME" || echo " Not mounted yet — AutoFS will mount on demand."

echo "✅ Client AutoFS setup is complete."
# ====== END OF CONFIGURATION ======