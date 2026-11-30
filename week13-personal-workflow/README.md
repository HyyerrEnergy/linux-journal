# Week 13 — Automated Downloads Organizer

**Student:** Matthew Walls  
**Course:** IT 186  
**Project:** Compose and Demo a Personal Workflow

## Purpose

I created an automated Downloads Organizer for my Linux virtual machine running on my personal computer, CryoCore.

As an information technology student, I regularly work with screenshots, assignment documents, installation packages, compressed archives, and other files. Over time, these files can clutter my Downloads folder and make it difficult to locate specific materials.

My workflow addresses this problem by automatically sorting downloaded files into organized folders based on their file extensions.

## Semester Building Blocks

This project combines three concepts covered throughout the semester:

- **Week 2 — Pipes and small utilities:** I used Linux utilities such as `mkdir`, `mv`, `date`, and `tee` to perform individual tasks. Pipes allow the script to display activity while simultaneously recording it in a log.
- **Week 7 — Safe Bash scripting:** I used quoted variables, conditional statements, loops, error handling, duplicate protection, and a dry-run option.
- **Week 8 — Scheduled automation:** I used cron to execute the script automatically every 15 minutes.

These components work together to create an automated workflow that does not require constant manual interaction.

## How It Works

The Bash script scans the Downloads directory and identifies files based on their extensions. Files are sorted into Documents, Images, Archives, Installers, Videos, or Other folders.

The script creates destination folders when necessary and records its activity in a timestamped log.

## Running the Workflow

Make the script executable:

`chmod +x organize-downloads.sh`

Run the organizer manually:

`./organize-downloads.sh`

Preview changes without moving files:

`./organize-downloads.sh --dry-run`

Test using a separate directory:

`DOWNLOADS_DIR="$HOME/Downloads-Week13-Test" ./organize-downloads.sh`

## Scheduled Execution

The script can be scheduled using the user's crontab:

`*/15 * * * * "$HOME/week13-workflow/organize-downloads.sh"`

This schedule executes the script every 15 minutes.

## Safety and Robustness

The script includes several safety features:

- Variables are quoted to support filenames containing spaces.
- Existing files are never intentionally overwritten.
- Incomplete downloads are skipped.
- Hidden files, directories, and symbolic links are ignored.
- Unsafe destination paths are rejected.
- A dry-run option previews changes.
- File locking prevents simultaneous executions.
- Repeated executions do not unnecessarily move previously organized files.
- A separate test directory allows testing without modifying personal downloads.

## Activity Logging

The workflow records its activity in:

`~/.local/state/download-organizer.log`

This log helps track moved files, skipped files, and execution results.

## Conclusion

This project demonstrates how individual Linux tools can be combined to solve a practical problem. Instead of manually organizing downloaded files, I can allow a Bash script and scheduled cron job to perform the task automatically.

The workflow demonstrates scripting, scheduling, file management, logging, and safe automation practices that can also be applied to larger information technology and system administration tasks.
