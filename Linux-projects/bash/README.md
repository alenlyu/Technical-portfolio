# Interactive backup script (Bash)
##### bash | scripting | shell

## Preface, or Why I chose this project
Staff should not have to memorize tar options to make a backup, and mistakes in manual commands can overwrite data or leave incomplete archives. This project turns the backup process into an interactive tool that asks for each input, checks it before doing anything, and only creates the archive when everything is valid. Optional gzip compression keeps archives smaller for storage, and the script exits with clear error messages so it can also be used in scheduled jobs.

## OVERVIEW
A Bash script that creates `tar` archives of files and directories through a guided, prompt-based interface. It suggests optional gzip compression and checks every input before it starts the backup. Check out the full script [here](./assets/README.sh)

### How the script works?

I wrote this script to back up files and folders from the terminal. It asks questions step by step, checks each answer, and only creates the archive once everything looks right.

1. "#! = Shebang" line. The first line tells the kernel which interpreter to use. #!/bin/bash, tells the kernel to run the file with Bash.
```
#!/bin/bash
```

2. The script asks which files or folders to back up and saves the answer in srcs. If I press Enter without typing anything, it stops and tells me no paths were entered.
```
# Getting the sources

echo "Enter one or more files or folders to back up."
read srcs
```

3. The script loops through each path and tests it. test -f checks for a regular file, and test -d checks for a folder. If a path doesn't exist, the script says which one is wrong and quits before doing any work.
```
# Checking the sources

if test "$srcs" = ""
then
    echo "No source paths entered."
    exit 1
fi
```

4. Next, it asks where to save the backup and confirms that the folder exists. It won't create a missing folder, so it stops if the folder isn't there.
```
# Checking the destination

for src in $srcs
do
    if test -f "$src" || test -d "$src"
    then
        echo "Found: $src"
    else
        echo "Error: '$src' does not exist."
        exit 1
    fi
done
```

5. I enter a name without an extension. The script rejects an empty name and adds .tar or .tar.gz later.

```
# Naming the archive

echo "Enter the backup filename without .tar or .tar.gz:"
read bname

if test "$bname" = ""
then
    echo "Error: backup name cannot be empty."
    exit 1
fi
```

6. The script asks whether to compress the archive. A case statement handles the answer:
```
# Choosing compression

echo "Compress the backup with gzip? (y/n):"
read comp

case "$comp" in
    y|Y|yes|Yes|YES)
        bfile="$bdir/$bname.tar.gz"
        topt="-czf"
        ;;
    n|N|no|No|NO)
        bfile="$bdir/$bname.tar"
        topt="-cvf"
        ;;
    *)
        echo "Error: enter y or n."
        exit 1
        ;;
esac
```

A yes answer creates a .tar.gz file using -czf.
A no answer creates a plain .tar file using -cvf.
Anything else prints an error and exits.

The script builds the archive with the options and paths it collected. It checks whether tar succeeded. If it did, the script prints the full path to the backup. If not, it reports the failure and exits with an error code.
```
# Running tar

if tar "$topt" "$bfile" $srcs
then
    echo "Backup completed successfully."
    echo "Backup file: $bfile"
else
    echo "Backup failed."
    exit 1
fi
```


Finally, the last line, exit 0, tells the shell the script finished successfully.
```
# Exiting

exit 0
```

### Confirmed:

![script](./img/script.jpg)

All the checks happen before tar runs, so a typo won't leave a half-finished archive behind.
Error exits return a nonzero status, so a cron job or another script can tell when something went wrong.
Paths with spaces won't work as written, because the script splits the input on whitespace. Switching to an array would fix that.
