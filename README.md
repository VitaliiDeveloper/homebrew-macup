# homebrew-macup

Homebrew tap for [macup](https://github.com/VitaliiDeveloper/macup): checks, updates and safe cache cleanup for a developer's Mac.

```bash
brew install vitaliideveloper/macup/macup
```

Update with `brew upgrade macup` (`macup update` does it too), remove with `macup uninstall` or `brew uninstall macup`.

## Updates

The Update macup workflow checks the latest public release at minutes 17 and 47 each hour. It verifies the checksum, GitHub attestation, Apple signature and notarization, then tests an upgrade and a fresh install before pushing the formula. Only the final job has write access. Pull requests cannot publish. Re-running the same release leaves the formula unchanged.

Use **Actions → Update macup → Run workflow** on main to check immediately. GitHub may delay scheduled jobs or disable them after 60 days without repository activity. Re-enable the workflow from Actions if needed.
