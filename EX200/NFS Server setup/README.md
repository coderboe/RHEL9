## 📁 NFS AutoFS Network File Share Setup
This project provides Bash automation scripts to configure an NFS server and an AutoFS client for dynamic network-mounted user directories.

## 📌 Features
- ✅ NFS server with exportable shared directory
- ✅ AutoFS client with on-demand mounts
- ✅ Demo user (autofs01) with auto-mounted home
- ✅ Secure and customizable
- ✅ Tested on RHEL/CentOS/Rocky Linux

### 📡 Network Architecture

    [ NFS Server ]                        [ AutoFS Client ]
    /shared/autofs01   <==== NFS ===>    /shared/autofs01
         │                                      │
     User: autofs01                    Auto-mounted on access


## ⚙️ Setup Instructions

**🔧 1. Server Setup**
### 🖥️ File: nfs_server_setup.sh
```bash
chmod +x nfs_server_setup.sh
sudo ./nfs_server_setup.sh
```
**What it does:**
- Installs NFS packages
- Creates /shared/autofs01 directory
- Creates autofs01 user and group
- Exports NFS directory to client IP
- Configures firewall

**🔧 2. Client Setup**
### 🖥️ File: nfs_client_setup.sh
```bash
chmod +x autofs_client_setup.sh
sudo ./nfs_client_setup.sh
```
**What it does:**
- Installs AutoFS and NFS client tools
- Creates autofs01 user and home mount point
- Configures /etc/auto.master and /etc/auto.shared
- Auto-mounts the NFS share when accessed


## 👤 Default Demo User

| Username | Password | Home Directory     |
| -------- | -------- | ------------------ |
| autofs01 | autofs01 | `/shared/autofs01` |

## 🛡️ Requirements
- Operating System: RHEL / CentOS / Rocky Linux 8/9

- Privileges: Must be run as root

- Connectivity: Ensure NFS server is reachable from the client

## 📂 Directory Tree
 NFS Server Setup
- ├── README.md
- ├── nfs_server_setup.sh
- └── autofs_client_setup.sh

## 🧪 Test Commands (Client)

```bash
su - autofs01
cd ~
pwd    # should be /shared/autofs01
```
## 📝 Notes
- This setup assumes a basic understanding of NFS and AutoFS concepts.
- Ensure proper permissions and access controls are in place.
- Test the setup thoroughly before deploying in a production environment.

## 📝 License
MIT License. See LICENSE file.