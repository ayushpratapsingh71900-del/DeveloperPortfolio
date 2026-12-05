# Linux and System Documentation

This section preserves the Ubuntu on WSL2 profile and terminal output gathered during the earlier capstone work.

## Files

- `system_profile.md` records the OS, kernel, CPU, memory, and mounted Windows storage as captured in the existing report. Sample memory values can vary between runs.
- `commands_output.txt` preserves the existing terminal output. It includes a directory listing, process table, filesystem mounts, and memory/swap figures.
- `binary_conversion.md` explains decimal-to-binary and binary-to-decimal conversion with worked examples.
- `verify_evidence.sh` checks that these evidence files exist and contain the expected sections.

Run the verifier from the repository root:

```bash
bash Linux/verify_evidence.sh
```

The system profile deliberately does not claim that the physical storage is an HDD or SSD; the earlier WSL capture did not verify that detail.
