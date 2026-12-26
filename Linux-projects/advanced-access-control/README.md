# Linux authentication and access control

**Environment:** OpenSUSE Linux VM  
**Tools:** PAM, ACL, YaST, Linux terminal  
**Main topics:** User authentication, display manager configuration, file permissions, access control lists

## Project overview

I worked with Linux authentication and access control in OpenSUSE. The lab focused on two areas: restricting root access through the graphical login screen and managing directory and file permissions using ACLs.

I used two accounts, `root` and `geeko`, to test how different authentication rules and permissions affected access to the system.

## Part 1. Restricting graphical root login with PAM

I started by changing the PAM configuration to prevent the root account from logging in through the graphical login screen.

I edited `/etc/pam.d/xdm` and added the following authentication rule:

`auth required pam_securetty.so`

Since OpenSUSE 15 uses `update-alternatives` to manage display managers, I checked the available options and selected `xdm` as the default display manager.

I then restarted the system and attempted to log in through the graphical login screen using the root account.

**Testing:** Confirmed that the graphical root login was denied. I also checked that I could still log in with the regular `geeko` account.

To test the configuration, I removed the PAM rule and switched the default display manager back to `sddm`. I then checked that root could log in again.

## Part 2. Configuring access permissions with ACLs

Next, I worked with Access Control Lists (ACLs) to give a specific user access to a directory without changing its ownership.

I created a test directory at `/tmp/acl_test` and restricted its permissions using:

`chmod 700 acl_test`

With these permissions, only the directory owner had access. I switched to the `geeko` account and tried to open the directory. Access was denied.

I then used `getfacl` to inspect the existing permissions and added an extended ACL:

`setfacl -m u:geeko:rwx acl_test/`

This granted `geeko` read, write, and execute permissions on the directory without changing its owner or the standard permission settings.

**Testing:** Switched back to `geeko` and successfully accessed the directory. Used `getfacl` to verify the updated permissions.

## Part 3. Configuring default ACLs

After working with permissions on an existing directory, I tested how ACLs could be inherited by newly created files.

First, I created a file named `without_default_acl` and checked its permissions using `getfacl`.

I then added a default ACL to the parent directory:

`setfacl -d -m u:geeko:rw /tmp/acl_test/`

This granted the `geeko` user read and write permissions on new files created inside the directory, subject to the effective permission mask.

I created another file named `with_default_acl` and checked its permissions.

**Testing:** Logged in as `geeko` and attempted to write to both files. The user could modify `with_default_acl`, which inherited the default ACL, but could not modify `without_default_acl`, which was created before the default ACL was configured.

## Part 4. Removing ACL entries and permissions

Finally, I tested how to remove individual ACL entries and restore the original access restrictions.

I first removed the specific ACL entry for `geeko` from `with_default_acl`:

`setfacl -x u:geeko with_default_acl`

I checked the updated permissions using `getfacl` and inspected the file attributes with `ls -l`.

I then removed all extended ACL entries from the file:

`setfacl -b with_default_acl`

**Testing:** Checked the permissions again using `getfacl` and `ls -l`. I also repeated the write-access tests as `geeko` to confirm that the user could no longer modify the files after the ACL permissions were removed.



## What I learned:

Through this lab, I learned how Linux handles user authentication and how to control access to files and directories at a more specific level.

I can use this knowledge to investigate file access issues, manage permissions on shared directories, and give users access to the resources they need without unnecessarily exposing files to other users.

```
"OpenSUSE doesn't tell people what to do. ⁠ They can do what they want." - former openSUSE team head (via Reddit, r/openSUSE)
```

With that said, I understand that instead of assuming a configuration is operating just because the commands executed successfully, more importantly is to test permissions from the affected user's account.
