#!/bin/bash
# Exit on error
set -e

# Check for root
if [ "$EUID" -ne 0 ]; then
  echo "❌ Please run as root."
  exit 1
fi

# ====== CONFIGURATION ======
SHARE_ROOT="/shared"
CLIENT_IP="192.168.0.61"  # <-- Replace with your client IP or subnet
AUTOFS_USER="autofs01"
AUTOFS_GROUP="autofsusers"
USER_HOME="$SHARE_ROOT/$AUTOFS_USER"
USER_PASS="autofs01"

echo "✅ Installing NFS and RPC packages..."
dnf install -y nfs-utils rpcbind

echo "✅ Enabling and starting NFS services..."
systemctl enable --now nfs-server rpcbind
systemctl restart nfs-server

echo "✅ Creating shared directory structure..."
mkdir -p "$USER_HOME"
chmod -R 777 "$SHARE_ROOT"

echo "✅ Creating group and user..."
groupadd -f "$AUTOFS_GROUP"
useradd -d "$USER_HOME" -g "$AUTOFS_GROUP" "$AUTOFS_USER" || echo "  User may already exist"
echo "$USER_PASS" | passwd --stdin "$AUTOFS_USER"

echo "✅ Configuring /etc/exports..."
cat <<EOF > /etc/exports
$SHARE_ROOT $CLIENT_IP(rw,sync,no_root_squash,no_subtree_check)
EOF

echo "✅ Exporting NFS shares..."
exportfs -rav

echo "✅ Configuring firewall for NFS..."
firewall-cmd --add-service={nfs,mountd,rpc-bind} --permanent
firewall-cmd --reload

echo "✅ Server NFS setup is complete."
echo "📁 Shared directory: $USER_HOME"
echo "✅ NFS is now available on $CLIENT_IP"