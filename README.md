# IT-Technical-Portfolio
collection of my technical projects

[Linux openSUSE server](https://github.com/alenlyu/Technical-portfolio/tree/main/Linux-projects/README.md)

[Windows Server 2016](https://github.com/alenlyu/Technical-portfolio/tree/main/Windows-projects/README.md)


# IT Technical Portfolio

Hands-on systems administration projects covering **Linux (openSUSE)** and **Windows Server 2016**. Each project includes the goal, the procedures, the tools used, and the verification steps that confirm the result.

![openSUSE](https://img.shields.io/badge/Linux-openSUSE-73BA25?logo=opensuse&logoColor=white)
![Windows Server](https://img.shields.io/badge/Windows-Server%202016-0078D4?logo=windows&logoColor=white)
![PowerShell](https://img.shields.io/badge/Scripting-PowerShell-5391FE?logo=powershell&logoColor=white)
![Bash](https://img.shields.io/badge/Scripting-Bash-4EAA25?logo=gnubash&logoColor=white)

## Projects at a Glance

| Platform | Project | What it covers | Key tools |
|----------|---------|----------------|-----------|
| Linux | [Configuring Network Services](./Linux-projects/network-services) | [Add specific services, e.g., DNS, DHCP, SSH] | [Tools] |
| Linux | [Advanced ACL](./Linux-projects/advanced-access-control) | Fine-grained file permissions beyond standard owner/group/other rules | `setfacl`, `getfacl` |
| Linux | [Backup and Recovery](./Linux-projects/backup) | Full and incremental backups, disk imaging, scheduled backups, GRUB2 configuration | `tar`, `dd`, `rsync`, `cron`, `grub2-mkconfig` |
| Linux | [Monitoring Resource Utilization](./Linux-projects/monitoring) | Measuring CPU, memory, disk, and network load, and reducing resource use | `top`, `vmstat`, `iostat`, `free`, KSysGuard |
| Windows | [Project Name](./Windows-projects/project-1) | [Describe the goal and outcome] | [Tools] |
| Windows | [Project Name](./Windows-projects/project-2) | [Describe the goal and outcome] | [Tools] |

## Linux Projects (openSUSE)

Linux projects focus on command-line administration, storage, networking, and system performance.

- **Backup and recovery:** Restored data from full and incremental archives, imaged a disk, synchronized directories locally and over SSH, and automated backups with cron and Bash.
- **Performance analysis:** Measured how compile workloads affect CPU load, memory swapping, disk I/O, and network throughput, then tuned the boot target to reduce memory use.
- **Boot configuration:** Added a custom GRUB2 menu entry that boots to a console and tested it safely.
- **Networking and access control:** [Add one or two concrete results from these projects.]

➡️ [Browse all Linux projects](./Linux-projects)

## Windows Server Projects (Windows Server 2016)

Windows projects focus on [directory services, server roles, group policy, security, and automation — replace with the areas you covered].

- **[Project 1]:** [Describe what you built or configured and the result.]
- **[Project 2]:** [Describe what you built or configured and the result.]
- **Automation:** [Describe any PowerShell scripts you wrote and what they automate.]

➡️ [Browse all Windows projects](./Windows-projects)

## Skills

| Area | Skills |
|------|--------|
| **Operating systems** | openSUSE Linux, Windows Server 2016 |
| **Linux administration** | Root access, user management, `zypper`/YaST, systemd, GRUB2 |
| **Storage and backup** | `tar`, `dd`, `rsync`, incremental backups, disk imaging |
| **Performance monitoring** | `top`, `vmstat`, `iostat`, `free`, `sysstat`, KSysGuard |
| **Access control** | Linux ACLs (`setfacl`/`getfacl`), [Windows permissions, e.g., NTFS and share permissions] |
| **Windows administration** | [Active Directory, DNS, DHCP, Group Policy, etc.] |
| **Scripting and automation** | Bash, cron, [PowerShell] |
| **Networking** | [SSH, DNS, DHCP, IP addressing, etc.] |

## Repository Structure

```
IT-Technical-Portfolio/
├── Linux-projects/
│   ├── advanced-access-control/
│   ├── backup/
│   ├── monitoring/
│   ├── network-services/
│   └── README.md
├── Windows-projects/
│   └── README.md
└── README.md
```

## Environment

- **Linux:** openSUSE in a virtual machine
- **Windows:** Windows Server 2016 in a virtual machine

## Contact

[Your name] · [LinkedIn URL] · [Email]
