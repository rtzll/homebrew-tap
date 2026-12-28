# Homebrew tap

Install a tool by its full name. Homebrew can then trust that formula individually.

| Tool | Install |
| --- | --- |
| [Sap](https://github.com/rtzll/sap) · Git worktrees with APFS file sharing | `brew install rtzll/tap/git-sap` |
| [tldw](https://github.com/rtzll/tldw) · YouTube video summaries | `brew install rtzll/tap/tldw` |

Sap requires Git and macOS 15 or later on Apple Silicon. Run `git sap doctor` inside a worktree to check your setup. If you enabled prewarming, run `git sap cool` once per warmed repository before uninstalling.

## Maintenance

GoReleaser generates `tldw.rb` in the tldw release process. Keep both formulae at the tap root so Homebrew discovers both.

For Sap, follow the [release checklist](https://github.com/rtzll/sap/blob/main/docs/release.md). Update `git-sap.rb` with the published archive URL and SHA-256 from the same release. The Sap workflow in this tap checks the formula on macOS, including a real checkout and an edit to a cloned build artifact.
