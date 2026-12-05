# CS Fundamentals Capstone

This repository brings together four practical sections worth 25 marks each: Linux and system documentation, shell scripting, GitHub and API interaction, and a developer portfolio with a career roadmap.

- **GitHub profile:** https://github.com/ayushpratapsingh71900-del
- **LinkedIn:** https://www.linkedin.com/in/ayush-pratap-singh-40b372431/

## Capstone sections

| Section | Marks | Evidence in this repository |
|---|---:|---|
| Linux and System Documentation | 25 | [System profile](Linux/system_profile.md), [captured command output](Linux/commands_output.txt), [binary conversion notes](Linux/binary_conversion.md), and [evidence verifier](Linux/verify_evidence.sh) |
| Shell Scripting | 25 | [System report](ShellScripts/sysinfo.sh), [saved report output](ShellScripts/sysinfo_output.txt), [backup utility](ShellScripts/backup.sh), and [script checks](ShellScripts/test_capstone.sh) |
| GitHub and API Interaction | 25 | [Python API collector](API/fetch_api_data.py), raw [GitHub profile JSON](API/github_profile.json), [sample posts JSON](API/sample_posts.json), and [API summary](API/api_summary.md) |
| Portfolio and Career Roadmap | 25 | [Portfolio website](index.html), [resume PDF](Portfolio/resume.pdf), [semester roadmap](Portfolio/learning_roadmap.md), and [submission checklist](Portfolio/submission_checklist.md) |

## Repository layout

```text
Linux/          System profile, terminal output, binary notes, verifier
ShellScripts/   System report, one-folder backup utility, and tests
API/            Python collector, raw JSON snapshots, API guide, JS client
Portfolio/      Website, resume PDF, semester roadmap, checklist
Screenshots/    Genuine backup, GitHub, and LinkedIn screenshots
index.html      Portfolio landing page
```

## Run the checks

Requirements: Bash on Linux or Git Bash on Windows, and Node.js 18 or later. The API client uses Node's built-in `fetch`; no package installation is needed.

```bash
bash Linux/verify_evidence.sh
bash ShellScripts/test_backup.sh
bash ShellScripts/test_capstone.sh
node --test API/github_profile.test.js
node --check API/github_profile.js
node --check Portfolio/site.js
```

## Try the API client

Fetch the public profile and repositories for the account used in this portfolio:

```bash
node API/github_profile.js --username ayushpratapsingh71900-del
```

To save the response locally, pass `--output API/profile_response.json`. That generated file is ignored by Git so a live API snapshot is not accidentally committed. A network connection is required for the live request.

## Fetch raw API evidence

The Python collector saves the current public GitHub profile and JSONPlaceholder posts:

~~~bash
python3 API/fetch_api_data.py
~~~

Read [API/api_summary.md](API/api_summary.md) for the REST status-code summary and jq examples.

## Open the portfolio

[View the live portfolio](https://ayushpratapsingh71900-del.github.io/DeveloperPortfolio/) or open `index.html` locally. The static page includes verified study context, GitHub and LinkedIn links, the capstone project, and the selected Data Science roadmap. No unsupported experience or fabricated screenshots are presented.

## Evidence notes

The Linux profile and raw terminal output preserve genuine readings collected in Ubuntu on WSL2. Memory and volume usage are sample readings that can change. The NVMe SSD model and type were verified from Windows device information. The Screenshots folder contains the genuine GitHub profile, LinkedIn profile, and successful backup run screenshots supplied or captured by the student. See [the submission checklist](Portfolio/submission_checklist.md) before turning this in.

## Remaining personalized submission steps

- The system report and public resume have been added using the details you supplied; the public resume omits your phone number.
- Batch 2026-2030 is shown on the portfolio website.
- Your GitHub and LinkedIn screenshots and the successful backup screenshot are included.
- GitHub profile pinning is confirmed. The portfolio is live at [the GitHub Pages URL](https://ayushpratapsingh71900-del.github.io/DeveloperPortfolio/) from `main` / root.
- The LinkedIn headline, Higher Education industry, K.R. Mangalam University education, and DeveloperPortfolio project with its GitHub repository link are verified on the live profile.
