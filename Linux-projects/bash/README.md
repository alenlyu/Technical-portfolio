# Interactive backup script (Bash)
## bash | scripting | shell

A Bash script that creates `tar` archives of files and directories through a guided, prompt-based interface. It suggests optional gzip compression and checks every input before it starts the backup.

### How the script works?

I wrote this script to back up files and folders from the terminal. It asks questions step by step, checks each answer, and only creates the archive once everything looks right.

"#! = Shebang" line. The first line tells the kernel which interpreter to use. #!/bin/bash, tells the kernel to run the file with Bash.
```
#!/bin/bash
```

Getting the sources. The script asks which files or folders to back up and saves the answer in srcs. If I press Enter without typing anything, it stops and tells me no paths were entered.

Checking the sources. The script loops through each path and tests it. test -f checks for a regular file, and test -d checks for a folder. If a path doesn't exist, the script says which one is wrong and quits before doing any work.

Checking the destination. Next, it asks where to save the backup and confirms that the folder exists. It won't create a missing folder for you, so it stops if the folder isn't there.

Naming the archive. I enter a name without an extension. The script rejects an empty name and adds .tar or .tar.gz later.

Choosing compression. The script asks whether to compress the archive. A case statement handles the answer:

A yes answer creates a .tar.gz file using -czf.
A no answer creates a plain .tar file using -cvf.
Anything else prints an error and exits.

Running tar. The script builds the archive with the options and paths it collected. It checks whether tar succeeded. If it did, the script prints the full path to the backup. If not, it reports the failure and exits with an error code.

Exiting. The last line, exit 0, tells the shell the script finished successfully.

### Confirmed:

All the checks happen before tar runs, so a typo won't leave a half-finished archive behind.
Error exits return a nonzero status, so a cron job or another script can tell when something went wrong.
Paths with spaces won't work as written, because the script splits the input on whitespace. Switching to an array would fix that.
