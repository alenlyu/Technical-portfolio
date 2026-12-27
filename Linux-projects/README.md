# My Linux openSUSE projects.
[Configuring network services](https://github.com/alenlyu/Technical-portfolio/blob/main/Linux-projects/network-services/README.md)

[Advanced ACL](https://github.com/alenlyu/Technical-portfolio/blob/main/Linux-projects/advanced-access-control/README.md)

[Managing backup and recovery](https://github.com/alenlyu/Technical-portfolio/blob/main/Linux-projects/backup/README.md)

[Monitoring resources utilization](https://github.com/alenlyu/Technical-portfolio/blob/main/Linux-projects/monitoring/README.md)


# Linux Systems Administration Projects

Hands-on openSUSE labs covering network services, access control, backup and recovery, and resource monitoring. Each project includes step-by-step procedures, command-line examples, and verification steps.

![openSUSE](https://img.shields.io/badge/OS-openSUSE-73BA25?logo=opensuse&logoColor=white)
![Bash](https://img.shields.io/badge/Shell-Bash-4EAA25?logo=gnubash&logoColor=white)

## Projects

| Project | What it covers | Key tools |
|---------|----------------|-----------|
| [Configuring Network Services](./network-services) | [Describe what you configured] | [e.g., SSH, DNS, DHCP] |
| [Advanced ACL](./advanced-access-control) | [Describe permissions work] | `setfacl`, `getfacl` |
| [Backup and Recovery](./backup) | Full and incremental backups, disk imaging, automated backups, and GRUB2 configuration | `tar`, `dd`, `rsync`, `cron`, `grub2-mkconfig` |
| [Monitoring Resource Utilization](./monitoring) | Measuring CPU, memory, disk, and network load, and reducing resource use | `top`, `vmstat`, `iostat`, `free`, KSysGuard |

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

## Contact

[Your name] · [LinkedIn URL] · [Email]
