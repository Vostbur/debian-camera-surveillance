# Template usage

These files are starting points, not production-ready universal configs.

1. Read the matching reference document.
2. Copy the template to the host; do not edit the Git copy with private values.
3. Replace all placeholders and allocate unique camera IDs, paths and ports.
4. Verify directives against the installed software version.
5. Run syntax/config tests and test in isolation.
6. Keep local secrets outside Git.

## Cleanup template safety

The cleanup script defaults to `DRY_RUN=1`; the example systemd unit explicitly preserves that safe default. It also checks that the expected filesystem is mounted and the target directory is beneath that mount.

After testing with disposable files and reviewing the deletion policy, an administrator may deliberately change the local unit environment to `DRY_RUN=0`. Do not enable destructive cleanup merely by copying the template.
