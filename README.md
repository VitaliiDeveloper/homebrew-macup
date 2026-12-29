# homebrew-macup

Homebrew tap for [macup](https://github.com/VitaliiDeveloper/macup): checks, updates and safe cache cleanup for a developer's Mac.

Check the `LICENSE` in the [release archive](https://github.com/VitaliiDeveloper/macup/releases) before installing or upgrading. Under the [Macup Community License](https://github.com/VitaliiDeveloper/macup/blob/main/LICENSE), individuals and teams of up to 3 people may maintain their own Macs for free. Larger organizations and client services require a paid business license. Earlier releases keep their original terms.

```bash
brew install vitaliideveloper/macup/macup
```

Update with `brew upgrade macup` (`macup update` does it too), remove with `macup uninstall` or `brew uninstall macup`.

## Updates

The Update macup workflow checks the latest public release at minutes 17 and 47 each hour. It verifies the checksum, GitHub attestation, Apple signature and notarization, then tests an upgrade and a fresh install before pushing the formula. Only the final job has write access. Pull requests cannot publish. A manual run for the current release can correct its license without replacing the binary or changing its checksum.

The formula uses the license from the verified archive. Homebrew represents the custom Macup Community License as `:cannot_represent`. An unrecognized license stops the update.

Use **Actions → Update macup → Run workflow** on main to check immediately. GitHub may delay scheduled jobs or disable them after 60 days without repository activity. Re-enable the workflow from Actions if needed.
