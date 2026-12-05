# CS Fundamentals Capstone

This repository brings together four practical sections worth 25 marks each: Linux and system documentation, shell scripting, GitHub and API interaction, and a developer portfolio with a career roadmap.

## Capstone sections

| Section | Marks | Evidence in this repository |
|---|---:|---|
| Linux and System Documentation | 25 | [System profile](Linux/system_profile.md), [captured command output](Linux/commands_output.txt), [binary conversion notes](Linux/binary_conversion.md), and [evidence verifier](Linux/verify_evidence.sh) |
| Shell Scripting | 25 | [Safe project backup script](ShellScripts/backup_project.sh) and [smoke test](ShellScripts/test_backup.sh) |
| GitHub and API Interaction | 25 | [GitHub profile API client](API/github_profile.js), its [tests](API/github_profile.test.js), and [API guide](API/README.md) |
| Portfolio and Career Roadmap | 25 | [Portfolio website](index.html) and [career roadmap](Portfolio/career_roadmap.md) |

## Repository layout

```text
Linux/          System profile, terminal output, binary notes, verifier
ShellScripts/   Safe backup utility and smoke test
API/            GitHub public API client, documentation, and tests
Portfolio/      Responsive site styles, menu behavior, roadmap, checklist
index.html      Portfolio landing page
```

## Run the checks

Requirements: Bash on Linux or Git Bash on Windows, and Node.js 18 or later. The API client uses Node's built-in `fetch`; no package installation is needed.

```bash
bash Linux/verify_evidence.sh
bash ShellScripts/test_backup.sh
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

## Open the portfolio

Open `index.html` directly in a browser. The page is static and needs no build step or external images. It uses the name, study context, and account link already present on the public GitHub profile, and leaves out contact details, unsupported claims, and fabricated screenshots.

## Evidence notes

The Linux profile and raw terminal output preserve the values already collected in Ubuntu on WSL2. Memory figures are sample readings and can change between runs. The storage note avoids claiming a physical drive type because that was not verified. No screenshots are included because none were supplied. See [the submission checklist](Portfolio/submission_checklist.md) before turning this in.
