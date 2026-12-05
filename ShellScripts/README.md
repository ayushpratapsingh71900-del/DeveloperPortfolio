# Shell Scripting

`backup_project.sh` creates a compressed archive of a chosen project directory. It checks its arguments, refuses to place the backup inside the source tree, writes to a temporary archive first, and prints the final path. It never deletes or alters source files.

```bash
bash ShellScripts/backup_project.sh ./project ./backups
```

The script requires Bash, GNU `realpath`, `tar`, and standard command-line utilities. It resolves the destination and rejects an unsafe destination before creating it. Run the smoke test with:

```bash
bash ShellScripts/test_backup.sh
```
