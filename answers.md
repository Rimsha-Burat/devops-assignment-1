# DevOps Assignment 1

**Student Name:** Rimsha Iqbal  
**GitHub Username:** Rimsha-Burat

# Part 1 – DevOps Concepts

## Task 1: Problems in the Traditional Development and Operations Setup

1. **Slow software delivery:** Developers write the code, but operations teams handle deployment separately. This separation can cause delays and problems when releasing software.

2. **Poor communication:** Developers and operations teams may blame each other when something goes wrong. DevOps improves teamwork and shared responsibility.

## Task 2: Eight Stages of the DevOps Lifecycle and Free Tools

| Stage | Description | Free Tool |
|---|---|---|
| 1. Plan | Plan project tasks and requirements. | GitHub Issues |
| 2. Code | Write and manage source code. | Git |
| 3. Build | Build the application. | GitHub Actions |
| 4. Test | Check software for errors. | GitHub Actions |
| 5. Release | Prepare a version for release. | GitHub Releases |
| 6. Deploy | Install the application on a server. | SSH |
| 7. Operate | Manage the running application. | Linux |
| 8. Monitor | Check system activity and logs. | journalctl |

## Task 3: Actions for the CALMS Pillars

- **Culture:** Encourage teamwork and shared responsibility between developers and operations teams.
- **Automation:** Use scripts to perform repeated tasks automatically.
- **Lean:** Complete work in small steps and avoid unnecessary tasks.
- **Measurement:** Measure results, errors, and software performance.
- **Sharing:** Share knowledge, commands, and solutions with team members.

## Task 4: DORA Metrics and the Three Ways

**DORA Metrics:**

- Deployment Frequency measures how often software is released.
- Lead Time for Changes measures how long a code change takes to reach production.
- Change Failure Rate measures how often a release causes problems.
- Time to Restore Service measures how quickly a system recovers after a failure.

Deployment Frequency and Lead Time for Changes measure delivery speed. Change Failure Rate and Time to Restore Service measure stability.

**The Three Ways:**

1. **Flow:** Release small changes regularly to improve the delivery process.
2. **Feedback:** Use automated tests to identify problems quickly.
3. **Continual Learning:** Conduct blameless reviews and learn from mistakes.

---



# Part 2 – Linux Command Line

## Task 1: Create the Directory Structure

**Commands used:**

```bash
mkdir -p ~/assignment/linux/data/reports
mkdir -p ~/assignment/linux/data/archive
ls -R ~/assignment/linux
```

**Output:**

```text
/home/Rimsha/assignment/linux:
data

/home/Rimsha/assignment/linux/data:
archive  reports

/home/Rimsha/assignment/linux/data/archive:

/home/Rimsha/assignment/linux/data/reports:
```

**Screenshot:** `screenshots/p2t1.png`

## Task 2: Create Files and Set Permissions

**Commands used:**

```bash
cd ~/assignment/linux
touch report.txt run.sh
chmod 640 report.txt
chmod 754 run.sh
ls -l report.txt run.sh
```

**Actual output:**

```text
-rw-r----- 1 Rimsha Rimsha 0 Nov 30 14:14 report.txt
-rwxr-xr-- 1 Rimsha Rimsha 0 Nov 30 14:14 run.sh
```

**Explanation:**

- `report.txt` has permission 640: owner can read and write, group can read, and others have no permission.
- `run.sh` has permission 754: owner can read, write and execute; group can read and execute; others can only read.

**Screenshot:** `screenshots/p2t2.png`

## Task 3: Search a Log File

**Command used to create the log file:**

```bash
printf 'INFO start\nERROR disk full\nINFO user login\nWARN slow response\nERROR timeout\nINFO user logout\nERROR disk full\nINFO backup done\nWARN memory high\nERROR timeout\nINFO restart\nERROR disk full\n' > server.log
```

**Search commands:**

```bash
grep -c 'ERROR' server.log
grep -c 'WARN' server.log
grep 'ERROR' server.log | grep 'disk'
```

**Actual output:**

```text
5
2
ERROR disk full
ERROR disk full
ERROR disk full
```

**Answers:**

- Total ERROR lines: 5
- Total WARN lines: 2
- ERROR lines containing the word disk: 3

The `grep` command searches for matching text. The pipe (`|`) sends the output of one command to another command.

**Screenshot:** `screenshots/p2t3.png`

## Task 4: Run and Terminate a Background Process

**First process:**

```bash
sleep 600 &
ps -ef | grep '[s]leep 600'
```

**Actual process output:**

```text
Rimsha      1540    1148  0 14:20 pts/2    00:00:00 sleep 600
```

The process was stopped using:

```bash
kill 1540
```

**Second process:**

```bash
sleep 600 &
ps -ef | grep '[s]leep 600'
```

**Actual process output:**

```text
Rimsha      1570    1148  0 14:20 pts/2    00:00:00 sleep 600
```

It was forcefully stopped using:

```bash
kill -9 1570
```

A final process check showed no matching process.

**Explanation:** `kill` normally sends SIGTERM (signal 15), allowing a process to stop normally. `kill -9` sends SIGKILL (signal 9), which forcefully terminates it.

**Screenshot:** `screenshots/p2t4.png`

## Task 5: User, Groups and Sudo

**Commands used:**

```bash
whoami
groups
sudo apt update
```

**Actual output of `whoami`:**

```text
Rimsha
```

**Actual output of `groups`:**

```text
Rimsha adm dialout cdrom floppy sudo audio dip video plugdev users netdev
```

The `sudo apt update` command completed successfully. It fetched package information and reported that 163 packages could be upgraded.

**Explanation:**

- `whoami` displays the current username.
- `groups` displays the groups to which the current user belongs.
- `sudo` runs a command with administrator privileges.

**Screenshot:** `screenshots/p2t5.png`

---



# Part 3 – Git and GitHub

## Task 1: Initialize and Configure Git

I initialized my local Git repository and configured my identity.

```bash
git init
git config --global user.name "Rimsha Iqbal"
git config --global user.email "iqbalrimsha508@gmail.com"
```

## Task 2: Create Repository Files

I created the following files:

- README.md – describes the assignment repository.
- answers.md – contains assignment answers.
- .gitignore – prevents temporary and sensitive files from being tracked.

I added ignore rules for log, temporary, backup and environment files.

## Task 3: Verify Ignored Files

I created test files and checked them using:

```bash
git status --ignored --short
```

Git correctly marked `test.log`, `test.tmp`, `secrets.env` and `part2/server.log` as ignored.

## Task 4: Git Working Areas

Git has three main areas:

1. Working Directory – where files are created and edited.
2. Staging Area – where files are prepared using `git add`.
3. Repository – where changes are saved using `git commit`.

I demonstrated these areas using `part3/git-notes.txt`.

## Task 5: GitHub and SSH

I created a public GitHub repository:

https://github.com/Rimsha-Burat/devops-assignment-1

I generated an ED25519 SSH key, added its public key to GitHub and successfully tested the connection using:

```bash
ssh -T git@github.com
```

I connected my local repository using SSH and uploaded my commits with:

```bash
git push -u origin main
git push
```

## Commit History

- `fd00070` – Add assignment files and Part 2 Linux work
- `052df26` – Add Git workflow notes for Part 3







# Part 4 – Branching, Merge Conflicts, Pull Requests and Issues

## Task 1: Create a Branch and Fast-Forward Merge

I created a feature branch and added a greeting file.

```bash
git switch -c feature-greeting
echo "Hello from feature branch!" > greeting.txt
git add greeting.txt
git commit -m "Add greeting on feature branch"
git switch main
git merge feature-greeting
git push
```

The merge was completed successfully using a fast-forward merge.

## Task 2: Create and Resolve a Merge Conflict

I created two branches from main:

- greeting-conflict-a
- greeting-conflict-b

Both branches changed the same line in greeting.txt.

Branch A greeting:

```text
Hello from Branch A!
```

Branch B greeting:

```text
Hello from Branch B!
```

I merged Branch A into Branch B and Git reported a content conflict.

I resolved the conflict by keeping both greetings:

```text
Hello from Branch A!
Hello from Branch B!
```

I staged and committed the resolved file:

```bash
git add greeting.txt
git commit -m "Resolve greeting merge conflict and keep both greetings"
git push origin greeting-conflict-b
```

## Task 3: Pull Request

I created Pull Request #1 in my GitHub repository.

Title: Merge greeting conflict branch

Base branch: main

Compare branch: greeting-conflict-b

Link: https://github.com/Rimsha-Burat/devops-assignment-1/pull/1

The Pull Request is open.

## Task 4: GitHub Issue

I created GitHub Issue #2 with the title:

Add Part 6 notes

Description: Please add the Part 6 notes covering shell scripts, backup scripts, website checking, and cron jobs.

The issue will be closed through a commit message after completing Part 6.

## Partner Collaboration

I could not complete the partner fork, review and partner Pull Request task because I did not have a classmate available to collaborate. My own Pull Request demonstrates the Pull Request process, but it does not replace the partner collaboration requirement.
## Part 5: Services, Environment Variables and SSH

### Task 1: Install and Manage Apache

Installed Apache web server using:

```bash
sudo apt update
sudo apt install apache2 -y
```

Started and checked the Apache service:

```bash
sudo service apache2 start
sudo service apache2 status
```

Apache was successfully installed and showed `active (running)`.

### Task 2: Test Apache and Check Logs

Tested the local Apache webpage:

```bash
curl http://localhost
```

The default Apache Ubuntu page was displayed with the message "It works!"

Checked Apache logs:

```bash
sudo journalctl -u apache2 --no-pager -n 10
```

The logs confirmed that Apache started successfully.

### Task 3: Environment Variable

Set the environment variable in the terminal:

```bash
export APP_ENV=development
echo $APP_ENV
```

Configured the variable through systemd using an Apache service configuration file:

```ini
[Service]
Environment="APP_ENV=development"
```

Reloaded systemd and restarted Apache:

```bash
sudo systemctl daemon-reload
sudo systemctl restart apache2
```

Verified the configuration:

```bash
sudo systemctl show apache2 --property=Environment
```

The output confirmed `APP_ENV=development`.

### Task 4: Passwordless SSH

Installed the SSH server:

```bash
sudo apt install openssh-server -y
sudo systemctl start ssh
sudo systemctl status ssh
```

Generated a separate SSH key:

```bash
ssh-keygen -t ed25519 -f ~/.ssh/id_ed25519_localhost -C "Rimsha localhost"
```

Added the public key to authorized keys:

```bash
cat ~/.ssh/id_ed25519_localhost.pub >> ~/.ssh/authorized_keys
chmod 700 ~/.ssh
chmod 600 ~/.ssh/authorized_keys
```

Tested passwordless SSH login:

```bash
ssh -i ~/.ssh/id_ed25519_localhost Rimsha@localhost
```

The login was successful without entering the account password.

### Task 5: SCP File Transfer

Created a test file:

```bash
echo "This is my SCP file transfer test." > scp_test.txt
```

Transferred it using SCP:

```bash
scp -i ~/.ssh/id_ed25519_localhost scp_test.txt Rimsha@localhost:/tmp/scp_test_received.txt
```

Verified the transferred file:

```bash
cat /tmp/scp_test_received.txt
```

The file was transferred successfully and its contents were verified.

**Note:** Since a partner system was not available, localhost was used to demonstrate SSH authentication and SCP file transfer.



# Part 6 – Shell Scripts and Cron Jobs

## Task 1: System Report Script

Created a shell script named `sys_report.sh` to display system information.

**Commands used:**

```bash
nano scripts/sys_report.sh
chmod +x scripts/sys_report.sh
./scripts/sys_report.sh
```

The script displays:
- Current date and time
- Hostname
- Linux system information
- System uptime
- Disk usage
- Memory usage

**Result:** The script executed successfully and displayed the system report.

**Screenshot:** `screenshots/p6t1.png`

## Task 2: Backup Script

Created `backup_linux.sh` to copy a source folder into a timestamped backup folder.

**Commands used:**

```bash
chmod +x scripts/backup_linux.sh
mkdir -p projects/test_project
echo "This is my backup test file." > projects/test_project/test.txt
./scripts/backup_linux.sh projects/test_project backups
./scripts/backup_linux.sh missing_folder backups
```

**Successful backup output:**

```text
Backup completed successfully!
Backup saved at: backups/backup_20261130_174513
```

**Missing source output:**

```text
Error: Source folder does not exist!
```

**Result:** Both tests worked successfully. The script created a backup and displayed an error when the source folder was missing.

**Screenshot:** `screenshots/p6t2.png`

## Task 3: Website Status Check Script

Created `site_check.sh` to check the local Apache website using curl.

**Commands used:**

```bash
chmod +x scripts/site_check.sh
sudo systemctl start apache2
./scripts/site_check.sh
sudo systemctl stop apache2
./scripts/site_check.sh
sudo systemctl start apache2
```

**Website running output:**

```text
Website is UP. HTTP Status: 200
```

**Website stopped output:**

```text
Website is DOWN. HTTP Status: 000
```

**Result:** The script correctly detected both website conditions.

**Screenshots:**
- `screenshots/p6t3.png`
- `screenshots/p6t3-down.png`

## Task 4: Cron Jobs

Configured a cron job to run the system report automatically every two minutes.

**Cron configuration:**

```bash
crontab -e
```

Added this line:

```bash
*/2 * * * * /home/Rimsha/devops-assignment-1/scripts/sys_report.sh >> /home/Rimsha/devops-assignment-1/logs/cron_report.txt 2>&1
```

Verified the cron job:

```bash
crontab -l
```

Checked the automatically generated report:

```bash
cat logs/cron_report.txt
```

**Result:** Cron executed the system report automatically and saved its output in `logs/cron_report.txt`.

### Additional Cron Expressions

**1. Run a job daily at 2:30 PM:**

```text
30 14 * * *
```

**2. Run a job every weekday at 6:00 AM:**

```text
0 6 * * 1-5
```

**Screenshot files:**
- `screenshots/p6t4-1.png`
- `screenshots/p6t4-2.png`

**Conclusion:** I successfully created and tested three shell scripts and configured an automatic cron job in Ubuntu WSL.
