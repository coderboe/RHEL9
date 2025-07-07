## Repository server LAB Setup 


### 🔧 1. Mount RHEL ISO to the Server
```bash
# mkdir -p /mnt/cdrom
# mount /dev/sr0 /mnt/cdrom
# df -h
```
### 📁 2. Copy ISO Content to Local Directory

```bash
# mkdir /rhel9
# cd /rhel9
# cp -rf /mnt/cdrom/* .
# ls
# umount /mnt/cdrom
# df -h

```
### 📝 3. Create Local Repository File

```bash
# vim /etc/yum.repos.d/rhel9.repo

```
```bash
[BaseOS]
name = RHEL9 BaseOS
baseurl = file:///rhel9/BaseOS
gpgcheck = 0
enabled = 1

[AppStream]
name = RHEL9 AppStream
baseurl = file:///rhel9/AppStream
gpgcheck = 0
enabled = 1

```
**Save and exit:** :wq!

### 🔧 4. Disable Subscription Manager Plugin
```bash
# vim /etc/dnf/plugins/subscription-manager.conf
```
Find:
```bash
enabled = 1
```
Change to:
```bash
enabled = 0
```
**Save and exit:** :wq!

### 🔄 5. Verify Repos and Install httpd
```bash
# dnf repolist all
# dnf install httpd -y
# systemctl enable httpd
```
### 🚚 6. Move Repo Content to Web Server Directory
```bash
# mv /rhel9 /var/www/html

```
### 🔐 7. Set Correct SELinux Context
```bash
# chcon -Rvt httpd_sys_content_t /var/www/html
```
### 🔥 8. Configure Firewall for Web Access
```bash
# firewall-cmd --list-all
# firewall-cmd --permanent --add-service=http
# firewall-cmd --permanent --add-port=80/tcp
# firewall-cmd --reload

```
### 🔁 9. Restart Web Server
```bash
# systemctl restart httpd
```
## 🌐 Serve Repository Over HTTP
### 📝 10. Update Repo File to Use HTTP
```bash
# vim /etc/yum.repos.d/rhel9.repo
```
Find:
```bash
[BaseOS]
name = RHEL9 BaseOS
baseurl = http://content.examlab.com/rhel9/BaseOS
gpgcheck = 0
enabled = 1

[AppStream]
name = RHEL9 AppStream
baseurl = http://content.examlab.com/rhel9/AppStream
gpgcheck = 0
enabled = 1

```
**Save and exit:** :wq!

### 🖥️ 11. Configure /etc/hosts on Server or Clients
```bash
# vim /etc/hosts
```
```bash
127.0.0.1   localhost localhost.localdomain localhost4 localhost4.localdomain4
::1         localhost localhost.localdomain localhost6 localhost6.localdomain6

192.168.0.200   content.examlab.com   server
192.168.0.11    node1.examlab.com     node1
```
**Save and exit:** :wq!
