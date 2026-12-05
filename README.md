# harveyjing/homebrew-tap

Homebrew formulae for my tools.

```sh
brew install harveyjing/tap/ssh-copy-id-win
```

| Formula | What it does |
|---|---|
| [ssh-copy-id-win](https://github.com/harveyjing/ssh-copy-id-win) | `ssh-copy-id` for Windows: installs your SSH key on a Windows OpenSSH server, in the file Windows actually reads, with the permissions it requires |

## Releasing a new version (maintainer notes)

1. Tag the version in [ssh-copy-id-win](https://github.com/harveyjing/ssh-copy-id-win), for example `v0.1.2`.
2. Run the release workflow:
   ```sh
   gh workflow run release.yml --repo harveyjing/homebrew-tap -f version=0.1.2
   ```

It updates the formula, builds one bottle (prebuilt package) that works on every platform, uploads it here as a release, checks that it installs, and pushes the formula. Users then get it with `brew upgrade`.
