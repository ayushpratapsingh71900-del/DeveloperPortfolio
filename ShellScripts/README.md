# Shell Scripting

## Safe project backup helper

backup_project.sh creates a compressed archive of a chosen project directory. It checks its arguments, refuses to place the backup inside the source tree, writes to a temporary archive first, and prints the final path. It never deletes or alters source files.

~~~bash
bash ShellScripts/backup_project.sh ./project ./backups
~~~

Run its smoke test with:

~~~bash
bash ShellScripts/test_backup.sh
~~~

## Rubric-required scripts

backup.sh takes one source folder, writes a timestamped archive to ~/DeveloperPortfolio_Backups, prints the archive size, and appends the result to backup.log.

~~~bash
bash ShellScripts/backup.sh /path/to/folder
~~~

sysinfo.sh prints the student's name, roll number, current date, CPU and memory details, and the top three CPU processes. It prompts for the real roll number when ROLL_NO is not set. Save a real report with:

~~~bash
bash ShellScripts/sysinfo.sh | tee ShellScripts/sysinfo_output.txt
~~~

Run the rubric script checks with bash ShellScripts/test_capstone.sh. The test uses a clearly marked temporary roll number and does not create a fake submission report.
