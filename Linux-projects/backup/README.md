# Linux Backup and Recovery Labs
##### backups: full, incremental, local, and remote  | GRUB2 | bash scripting | cron scheduling

## Preface, or Why I chose this project
Losing data costs a company time, money, and trust, and a backup that has never been tested is not a real backup. This project builds a backup routine that protects data at several levels: full backups as a baseline, incremental backups to save storage and time, disk images for full system recovery, and automated jobs so nobody has to remember to run them. The GRUB2 part covers the case where a system fails to boot, so the server can be recovered without rebuilding it from scratch.

## OVERVIEW
This project is a series of five hands-on labs. **There are 5 tasks**. Each one starts with a real problem, such as losing data, moving files, or fixing a boot menu, and works through a solution from the command line. The labs build on one another, so the sequence below follows the order I worked through them.

## Task 1: Protecting a Web Directory with `tar`

The scenario is a web content directory (`/srv/www/htdocs`) that needs to be backed up and restored.

1. **Create a compressed archive** of the directory with `tar czf`, saving it to a temporary location.
2. **Simulate data loss** by deleting the directory, after confirming the archive exists.
3. **Restore** by copying the archive back and extracting it.

![Image](./img/1.jpg)

Next, I moved from full backups to incremental ones. A snapshot file records what has already been archived, so each new backup captures only the changes:

1. Create a full backup and save the snapshot file.
2. Add a new file to the directory.
3. Run an incremental backup, which picks up only the new file, and list its contents to confirm.

![Image](./img/2.png)

4. Delete the directory, then restore it by extracting the full backup and then the incremental one.

![Image](./img/3.jpg)

Incremental backups save time and storage on large datasets. Restoring in the correct order is important, because the full backup must come before the increments.

## Task 2: Imaging a Disk with `dd`

This lab covers making a raw, bit-for-bit copy of a device. The source is a course disc image attached to the virtual machine as a CD/DVD drive.

1. Check `/etc/fstab` and use `lsblk` to identify the optical drive. In a virtual machine, this is typically `sr0`.
2. Attach the ISO to the virtual machine's CD/DVD drive.
3. Copy the drive to a file with `dd`.
4. Create a mount point and mount the image using a loop device, which lets the system treat a file as a disk.
5. Browse the image, copy out a PDF manual, then unmount the image and delete the copy.

![Image](./img/4.jpg)

Imaging captures everything on a disk, including the structure, which makes it useful for forensics, cloning, and disaster recovery. Mounting an image lets you inspect it without restoring it.

## Task 3: Synchronizing Home Directories with `rsync`

This task moves from one-time copies to ongoing synchronization.

1. **Local backup:** Copy a user's home directory to a backup location with `rsync -av`.
2. **Incremental behavior:** Create a new file in the user's home directory and run the same `rsync` command again. The lab shows that only the new file and its directory are transferred.
3. **Remote backup:** Start the SSH service, then pull the home directory over SSH with `rsync -ave ssh`. Accept the host key and enter the account password when prompted.

![Image](./img/5.jpg)

4. **Cleanup:** Remove the test files.

![Image](./img/6.jpg)

`rsync` is one of the most common tools for backups because it transfers only changed data and works over SSH, so backups can be taken from another machine.

## Task 4: Automating Backups with `cron`

Here the manual backup from Task 3 becomes a scheduled job.

1. Write a short Bash script that runs the `rsync` backup and save it in `/usr/local/bin`.
2. Make it executable with `chmod`.
3. Schedule it with a cron entry. The lab sets the time a few minutes ahead so the result can be checked quickly.
4. Verify the backup ran by checking the destination directory after the scheduled time.

![Image](./img/7.jpg)

Backups only work if they run consistently, so implementing automation removes the reliance on someone remembering to run them.

## Task 5: Customizing the GRUB2 Boot Menu

The final task addresses a practical scenario: adding a boot option that starts Linux in a text console instead of the graphical desktop.

1. Reboot into the rescue console, then log in as root.
2. Create a script in `/etc/grub.d/` that generates a new menu entry. The entry specifies the kernel, initial RAM disk, root partition by UUID, and the console runlevel.
3. Make the script executable, then regenerate the GRUB configuration with `grub2-mkconfig`.
4. Reboot, select the new menu entry, log in, and start the graphical interface with `startx` when needed.

![Image](./img/8.jpg)

![Image](./img/9.jpg)

Boot configuration errors can stop a system from starting. This task taught me how to make changes safely, test them, and fall back to the standard boot option if something goes wrong.

## Skills I demonstrated

- **Data protection:** full, incremental, local, and remote backups
- **Recovery:** restoring data and verifying it after simulated loss
- **Disk management:** device identification, imaging, and loop-mounting
- **Automation:** Bash scripting and cron scheduling
- **System configuration:** GRUB2 boot customization and recovery planning
- **Tools:** `tar`, `dd`, `rsync`, `ssh`, `cron`, `mount`, `lsblk`, `grub2-mkconfig`, Bash, openSUSE
