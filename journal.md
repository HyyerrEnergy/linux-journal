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

# Week 4
I used `usermod -aG` because `-a` appends the developers group to the user's existing supplementary groups, while using `-G` by itself could replace the user's existing supplementary group memberships.

The permission string `-rw-r--r--` means this is a regular file; the owner can read and write it, the group can read it, and everyone else can read it. In octal, these permissions are `644`. After running `chmod 640 permission-test.txt`, the permissions changed to `-rw-r-----`, meaning the owner has read/write permission, the group has read permission, and others have no permissions.

The directory could not be entered because, for a directory, execute means traverse, so removing my execute permission prevented me from traversing into the directory.

When Alice created a file inside `/srv/shared`, its group was automatically set to `developers` because the directory has the setgid bit enabled. When Bob attempted to delete Alice's file, he was denied because the sticky bit prevents users from deleting files in the shared directory unless they own the file, own the directory, or have sufficient administrative privileges.

This VM contains my main user account along with the two lab accounts, Alice and Bob. My main account is a member of the `sudo` group, meaning it can use sudo to perform administrative tasks and reach root privileges. Alice and Bob were created for the lab and are members of the developers group but were not given sudo access. The `who` command showed that my main account was currently logged in to the VM. The `last` command showed the recent login history and confirmed which accounts had recently accessed the system. This provides a basic security overview of which users exist, who currently has access, and which account has administrative power.

# Week 5
Step 1: apt update must be run before apt upgrade because apt update refreshes the system's package lists so APT knows which newer package versions are available before attempting to upgrade them.

Step 2: I installed htop from the Ubuntu/Mint software repository using APT. The apt show htop output showed that htop depends on other packages, including libncursesw6, demonstrating that a package may require additional software libraries in order to work.

Step 3: I manually installed Discord from a vendor-provided .deb using dpkg -i. Unlike apt install, dpkg -i does not automatically resolve and install missing dependencies, so APT may be needed afterward with apt-get install -f to repair them.

Step 4: I installed Flatseal through Flatpak and Flathub. Flatpak applications are sandboxed and can work across different Linux distributions, but they generally use more disk space because they bring their own runtimes and require me to trust the application's Flatpak publisher/source.

Step 5: apt remove removes the program while generally leaving its system configuration files behind, whereas apt purge removes the program along with its package-managed configuration files; apt autoremove then removes dependencies that are no longer needed.

Step 6 — Field Guide: My VM contains software installed through several different paths. Standard system programs such as Bash are installed as packaged binaries under /usr/bin and come from the Linux distribution's configured APT repositories. Google Chrome also appears in the system path, but it was initially added manually using Google's .deb package, and its installation added a Google software source under /etc/apt/sources.list.d/ so future versions can be managed through APT. Flatseal was installed separately through Flatpak and Flathub rather than as a normal APT package. Checking command -v and the contents of /etc/apt/sources.list.d/ helped identify both where programs are located and where the machine obtains software updates.

## Week 6 – Markdown and Document Conversion

During Week 6, I learned how to create and format documents using Markdown instead of a traditional word processor. The purpose of this lab was to learn how plain-text files can be used to create professional documents in different formats without having to rewrite or reformat everything.

I started by installing Pandoc and the XeLaTeX PDF engine on my Linux Mint virtual machine using the terminal. I then created a file called `paper.md` and used Markdown formatting to organize my paper. This included a title, author, date, headings, bold and italic text, a list, a block quotation, a footnote, and a references section.

After writing the paper, I used Pandoc to convert the Markdown file into a Word document and a PDF. The commands I used were:

```bash
pandoc paper.md -o paper.docx
pandoc paper.md --pdf-engine=xelatex -o paper.pdf
```

I learned that Markdown makes it easier to focus on the content of a document while Pandoc handles the formatting and conversion. One of the biggest advantages is that I can make changes to one Markdown file and generate updated Word and PDF versions without having to edit each document separately.

This lab helped me become more comfortable using the Linux terminal for tasks that I would normally complete in Microsoft Word.

## Week 7 – Bash Scripting and GitHub

During Week 7, I learned how to write and run a Bash script to automate setting up a Linux system. I created a file called `install.sh` in my `dotfiles` directory on my Linux Mint virtual machine. The script was designed to install Git, Micro, and Tmux and create a symbolic link for my `.bash_aliases` file.

I used the `#!/bin/bash` shebang and `set -euo pipefail` to make the script safer. I also used variables, a loop, and conditional statements to check whether programs were already installed before trying to install them.

After making the script executable with `chmod +x install.sh`, I ran it twice to test idempotence. Both runs completed successfully, and the second run recognized that the programs were already installed. This showed that the script could be executed multiple times without causing problems.

I then installed ShellCheck to check the script for errors. ShellCheck originally reported an issue because there was a blank line before the shebang. I corrected the problem using Nano and ran ShellCheck again until it passed without errors.

Next, I created a GitHub repository called `linux-dotfiles` and used Git commands to commit and upload my files. I initially had authentication and permission errors when trying to push the repository. I resolved these issues by creating a GitHub personal access token with the correct permissions. After that, the push completed successfully.

Finally, I checked the scheduled tasks on my Linux Mint VM using these commands:

```bash
crontab -l
ls /etc/cron.*
systemctl list-timers
```

I found that my machine did not have any personal crontab jobs, but it did have scheduled maintenance tasks managed through Cron and systemd timers. These included package updates, log rotation, disk trimming, and database maintenance.

Overall, Week 7 taught me how Bash scripts can automate repetitive tasks, how to troubleshoot scripting errors, and how GitHub can be used to back up and manage my work. I also gained a better understanding of how Linux handles automated maintenance and scheduled tasks.

## Week 9 - Field Guide p.9

**VM:** My Linux Mint VM has an 80 GB system disk and a separate 5 GB data disk. Linux runs from the main disk, and the extra disk is formatted as ext4 and mounted at /data using its UUID.

**Recovery ladder:** Firmware → GRUB → Kernel/PID 1 → Service.

**What broke:** The bad UUID in /etc/fstab caused a mount dependency failure during system startup. Linux took longer to boot but eventually reached the desktop instead of emergency mode.

**How I fixed it:** I remounted root as read-write, removed the bad UUID entry, ran mount -a, and rebooted. Everything worked again, and I restored my Hyper-V checkpoint.

## Week 10 – Networking and Troubleshooting

This week I set up an nginx web server on my Linux Mint VM and tested it from my Windows computer. My VM uses eth0 with IP address 192.168.1.150/24 and gateway 192.168.1.1.

I configured UFW to block incoming traffic except ports 22 (SSH), 80 (web server), and 3389 (Remote Desktop). I tested ports 80 and 8080 to make sure the firewall was working.

I also practiced troubleshooting by purposely breaking DNS and testing my network step by step. I could still ping my gateway and 1.1.1.1, but DNS lookups failed. I restored DNS and confirmed everything worked again.

**Field Guide p.10:** My VM is a Linux Mint machine on the network that hosts a web server on port 80 and listens for SSH on port 22 and Remote Desktop on port 3389.