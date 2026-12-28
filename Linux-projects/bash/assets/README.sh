#!/bin/bash

# BACKUP SCRIPT by ALEN: 
# creates a tar archive with gzip compression as an option

echo "Enter one or more files or folders to back up."
read srcs

if test "$srcs" = ""
then
    echo "No source paths entered."
    exit 1
fi

# verify every source path before starting the backup.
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

# validate if the directory exists
echo "Enter the existing directory where the backup should be saved:"
read bdir

if test -d "$bdir"
then
    echo "Backup directory accepted."
else
    echo "Error: directory does not exist."
    exit 1
fi

echo "Enter the backup filename without .tar or .tar.gz:"
read bname

if test "$bname" = ""
then
    echo "Error: backup name cannot be empty."
    exit 1
fi

# create the archive with optional gzip compression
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

# create the selected archive and provide the result
if tar "$topt" "$bfile" $srcs
then
    echo "Backup completed successfully."
    echo "Backup file: $bfile"
else
    echo "Backup failed."
    exit 1
fi

exit 0
