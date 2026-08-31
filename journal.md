# Linux VM Journal Week 1
## Shell
I am using the Bash shell (`/bin/bash`)

## Revolution OS
It was interesting because I did not realize how much Linux what out in the world
## Linux Filesystem
One thing that surprised me about the Linux filesystem is that everything is organized under one root directory `/` instead of using separate drive letters like Windows.
## Absolute vs. Relative Paths
cd /etc = absolute path because it specficies the location starting at /
cd ..= relative path because it tells linux where to go based on your current loca
## Machine Identification
My machine is running Linux Mint 22.3 on x86_64 architecture, the hostname is cryocore-Virtual-Machine, and I am logged in as cryocore.

# Week 2
## Pipes and Redirection
Pipe command: `ls -l /etc | grep conf`

The pipe sent the output of `ls -l /etc` into `grep`, which filtered the results to only show lines containing "conf".

Redirection command: `ls /etc > etc-listing.txt`

The redirect took the output of `ls /etc` and saved it into the file `etc-listing.txt` instead of displaying it in the terminal.
## Hard Links and Symbolic Links
I created `original.txt` and made a hard link called `hardlink.txt`. Using `ls -i original.txt hardlink.txt` showed that both files had the same inode number.

The hard link kept working because both names point to the same inode and data. The symbolic link broke after I moved its target because the symlink was pointing to the original filename and location.
# Filesystem Layout

My root filesystem / is located on /dev/sda2. It has 78 GB of total storage, 13 GB is currently used, and it is 18% full.

# Bash Alias
I chose this alias because it gives me a detailed and easy-to-read file listing without having to type the full ls -alh command.

## Git Save Point

I initialized a Git repository in the folder containing my journal. I added journal.md and created a commit with the message Week 2 lab. Running git log showed the saved snapshot of my work