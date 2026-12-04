[README.md](https://github.com/user-attachments/files/35875604/README.md)
# Developer Ecosystem Portfolio

Beginner Developer Ecosystem Portfolio by **Kaushik Shankar Hansdah** (Roll No: 2601420032), K.R. Mangalam University.

This repository collects the work from all four labs of the semester: Linux and system documentation, shell scripting, Git and API interaction, and my professional portfolio.

## Repository Structure

| Folder | Question | Contents |
|---|---|---|
| [Linux/](Linux/) | Q1 (CO1) | `system_profile.md` (hardware table and binary conversion) and `commands_output.txt` |
| [ShellScripts/](ShellScripts/) | Q2 (CO2) | `sysinfo.sh` (system report), `backup.sh` (folder backup) and `sysinfo_output.txt` |
| [API/](API/) | Q3 (CO3) | `github_profile.json`, `sample_posts.json` and `api_summary.md` |
| [Portfolio/](Portfolio/) | Q4 (CO4) | `resume.pdf` and `learning_roadmap.md` |
| [Screenshots/](Screenshots/) | All | Proof screenshots for backup, GitHub and LinkedIn |

## Q1: Linux Commands and System Documentation
- Hardware details (CPU, RAM, storage, OS, kernel) collected with `lscpu`, `free -h`, `lsblk` and `uname -a`
- Manual binary conversion: 75 to binary and 110101 to decimal
- Outputs of `ls -la ~`, `ps aux | head -10`, `df -h` and `free -h`

## Q2: Shell Scripting and Automation
- `sysinfo.sh`: prints a report with name, roll number, date, CPU, memory and the top 3 processes
- `backup.sh`: creates a timestamped `.tar.gz` backup in `~/DeveloperPortfolio_Backups/` and writes a log line

```bash
chmod +x ShellScripts/*.sh
./ShellScripts/sysinfo.sh
./ShellScripts/backup.sh ~/DeveloperPortfolio
```

## Q3: GitHub and API Interaction
- Fetched my GitHub profile and the JSONPlaceholder posts with `curl`
- Extracted fields using `jq`
- Notes on REST APIs, status codes (200, 404) and the `jq` filter are in `API/api_summary.md`

## Q4: Developer Portfolio and Career Roadmap
- Technical resume: [Portfolio/resume.pdf](Portfolio/resume.pdf)
- Learning roadmap: [Portfolio/learning_roadmap.md](Portfolio/learning_roadmap.md)
- Portfolio website built with HTML and CSS in `index.html`

## Screenshots
![Backup demo](Screenshots/backup_demo.png)
![GitHub profile](Screenshots/github_profile.png)
![LinkedIn profile](Screenshots/linkedin_profile.png)

## Tools Used
Ubuntu (WSL2), Bash, Git and GitHub, curl, jq, HTML5, CSS3, Markdown

## Links
- GitHub profile: https://github.com/Kaushik-ops765
- LinkedIn: https://www.linkedin.com/in/YOUR_LINKEDIN
- Repository: https://github.com/Kaushik-ops765/Developer_eco_portfolio
