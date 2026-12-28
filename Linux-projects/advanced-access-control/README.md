# Linux authentication and access control
##### PAM | ACL | YaST | Linux terminal  

## Preface, or Why I chose this project
On a shared server, the standard owner, group, and other permissions are too blunt. A department may need read access for one team, write access for another, and nothing at all for everyone else. This project uses Access Control Lists to set those rules precisely. It also tightens system security by blocking direct graphical root login through PAM, so administrators must log in as a regular user and escalate privileges deliberately. Default ACLs make sure new files in a shared directory inherit the right permissions automatically.

## OVERVIEW
In this project, I worked with Linux authentication and access control in OpenSUSE. **There are 4 parts**. It is focused on two areas: restricting root access through the graphical login screen and managing directory and file permissions using ACLs.

I used two accounts, `root` and `geeko`, to test how different authentication rules and permissions affected access to the system.

## Part 1. Restricting graphical root login with PAM

I started by changing the PAM configuration to prevent the root account from logging in through the graphical login screen.

Into `/etc/pam.d/xdm`, I added the following authentication rule:

`auth required pam_securetty.so`

![Alt text](./img/1.jpg)

Since OpenSUSE 15 uses `update-alternatives` to manage display managers, I checked the available options and selected `xdm` as the default display manager.

I then restarted the system and attempted to log in through the graphical login screen using the root account.

![Alt text](./img/2.jpg)

Confirmed: the graphical root login was denied. I also checked that I could still log in with the regular `geeko` account.

Now, to test the configuration, I removed the PAM rule and switched the default display manager back to `sddm`. 

## Part 2. Configuring access permissions with ACLs

Next, I worked with Access Control Lists (ACLs) to give a specific user access to a directory without changing its ownership.

I created a test directory at `/tmp/acl_test` and restricted its permissions using:

`chmod 700 acl_test`

With these permissions, only the directory owner had access. I switched to the `geeko` account and tried to open the directory. Access was denied.

I then used `getfacl` to inspect the existing permissions and added an extended ACL:

`setfacl -m u:geeko:rwx acl_test/`

This granted `geeko` read, write, and execute permissions on the directory without changing its owner or the standard permission settings.

**Testing:** Switched back to `geeko` and successfully accessed the directory. Used `getfacl` to verify the updated permissions.

![Alt text](./img/3.jpg)

## Part 3. Configuring default ACLs

After working with permissions on an existing directory, I tested how ACLs could be inherited by newly created files.

First, I created a file named `without_default_acl` and checked its permissions using `getfacl`.

I then added a default ACL to the parent directory:

`setfacl -d -m u:geeko:rw /tmp/acl_test/`

This granted the `geeko` user read and write permissions on new files created inside the directory, subject to the effective permission mask.

I created another file named `with_default_acl` and checked its permissions.

**Testing:** Logged in as `geeko` and attempted to write to both files. The user could modify `with_default_acl`, which inherited the default ACL, but could not modify `without_default_acl`, which was created before the default ACL was configured.

![Alt text](./img/4.jpg)

## Part 4. Removing ACL entries and permissions

Finally, I tested how to remove individual ACL entries and restore the original access restrictions.

I first removed the specific ACL entry for `geeko` from `with_default_acl`:

`setfacl -x u:geeko with_default_acl`

I checked the updated permissions using `getfacl` and inspected the file attributes with `ls -l`.

I then removed all extended ACL entries from the file:

`setfacl -b with_default_acl`

**Testing:** Checked the permissions again using `getfacl` and `ls -l`. I also repeated the write-access tests as `geeko` to confirm that the user could no longer modify the files after the ACL permissions were removed.

![Alt text](./img/5.jpg)


## What I learned:

Through this lab, I learned how Linux handles user authentication and how to control access to files and directories at a more specific level.

I can use this knowledge to investigate file access issues, manage permissions on shared directories, and give users access to the resources they need without unnecessarily exposing files to other users.

```
"OpenSUSE doesn't tell people what to do. ⁠ They can do what they want." - former openSUSE team head (via Reddit, r/openSUSE)
```

With that said, instead of assuming a configuration is operating just because the commands executed successfully, more importantly is to test permissions from the affected user's account.
