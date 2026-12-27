# Linux Systems Administration projects

Collection of my hands-on openSUSE labs. Each project includes step-by-step procedures, command-line examples, and verification steps.

![ ](https://img.shields.io/badge/OS-openSUSE-73BA25?logo=opensuse&logoColor=white)
![Bash](https://img.shields.io/badge/Shell-Bash-4EAA25?logo=gnubash&logoColor=white)


# My Linux openSUSE projects.
[Configuring network services](https://github.com/alenlyu/Technical-portfolio/blob/main/Linux-projects/network-services/README.md)

[Advanced ACL](https://github.com/alenlyu/Technical-portfolio/blob/main/Linux-projects/advanced-access-control/README.md)

[Managing backup and recovery](https://github.com/alenlyu/Technical-portfolio/blob/main/Linux-projects/backup/README.md)

[Monitoring resources utilization](https://github.com/alenlyu/Technical-portfolio/blob/main/Linux-projects/monitoring/README.md)



## Projects

| Project | What it covers | Key tools |
|---------|----------------|-----------|
| [Configuring network services](https://github.com/alenlyu/Technical-portfolio/blob/main/Linux-projects/network-services/README.md) | Configuring DNS (forward and reverse lookup zones), Apache server (virtual host, User authentication, SSL), Samba server | DNS, `rcapache2`, `smbclient`|
| [Advanced ACL](https://github.com/alenlyu/Technical-portfolio/blob/main/Linux-projects/advanced-access-control/README.md) | PAM Configuration to disable graphical root login, configuring default ACL for a directory, deleting ACL| `setfacl`, `getfacl` |
| [Managing backup and recovery](https://github.com/alenlyu/Technical-portfolio/blob/main/Linux-projects/backup/README.md) | Full and incremental backups, disk imaging, automated backups, and GRUB2 configuration | `tar`, `dd`, `rsync`, `cron`, `grub2-mkconfig` |
| [Monitoring resources utilization](https://github.com/alenlyu/Technical-portfolio/blob/main/Linux-projects/monitoring/README.md) | Measuring CPU, memory, disk, and network load, and reducing resource use | `top`, `vmstat`, `iostat`, `free`, KSysGuard |

## Highlights

- **Backup automation:** Wrote a Bash script and scheduled it with cron to run recurring `rsync` backups.
- **Recovery:** Restored data from full and incremental archives and verified the results.
- **Performance analysis:** Measured how compile workloads affect CPU, memory swap, disk I/O, and network traffic.
- **Boot configuration:** Added a custom GRUB2 menu entry and tested it safely.

## Skills

- **Administration:** Root access, user management, package installation with `zypper`/YaST
- **Storage and backup:** `tar`, `dd`, `rsync`, incremental backups, disk imaging
- **Networking:** [Add the specific services and configurations you completed]
- **Security:** Advanced file permissions and ACLs
- **Monitoring:** `top`, `vmstat`, `iostat`, `free`, `sysstat`, KSysGuard
- **Scripting and scheduling:** Bash, cron

## Repository Structure

```
Linux-projects/
├── network-services/
├── advanced-access-control/
├── backup/
├── monitoring/
└── README.md
```

## Environment

openSUSE Linux running in a virtual machine.

## Creator

Alen · alyuu0102@gmail.com
