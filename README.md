# harveyjing/homebrew-tap

Homebrew formulae for my tools.

```sh
brew install harveyjing/tap/ssh-copy-id-win
```

| Formula | What it does |
|---|---|
| [ssh-copy-id-win](https://github.com/harveyjing/ssh-copy-id-win) | `ssh-copy-id` for Windows: installs your SSH key on a Windows OpenSSH server, in the file Windows actually reads, with the permissions it requires |

## Releasing a new version (maintainer notes)

Bottles (prebuilt packages) are built by GitHub Actions, so users never need a compiler.

1. Tag a new release in the tool's repo, for example `v0.1.2`.
2. Open a pull request here that updates the formula's `url` and `sha256`:
   ```sh
   brew bump-formula-pr --no-fork --url=https://github.com/harveyjing/ssh-copy-id-win/archive/refs/tags/v0.1.2.tar.gz harveyjing/tap/ssh-copy-id-win
   ```
3. The **brew test-bot** workflow builds bottles on macOS and Linux and runs `brew audit` and the formula's test.
4. When it passes, publish with the PR number:
   ```sh
   gh workflow run publish.yml --repo harveyjing/homebrew-tap -f pull_request=<number>
   ```
   The **brew pr-pull** workflow uploads the bottles to a GitHub release, adds the `bottle do` block to the formula, and pushes the result to `main`, which closes the pull request.

Don't merge these pull requests with GitHub's merge button: that skips the bottles.
