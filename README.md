# homebrew-tap

Homebrew formulas of Daniel Donoghue.

## Install

Homebrew loads a formula from a tap that is not official only if you trust it. Trust each formula
that you use, then install it:

```bash
brew trust --formula danieldonoghue/tap/container-compose
```

```bash
brew install danieldonoghue/tap/container-compose
```

| Formula | What it is |
|---|---|
| [`container-compose`](Formula/container-compose.rb) | Starts local development stacks from a Compose file on the Apple `container` runtime ([project](https://github.com/danieldonoghue/container-compose)) |

The formulas install the release binaries. Homebrew checks the SHA-256 hash of each download.

Always use the full name, for example `danieldonoghue/tap/container-compose`. The official Homebrew tap
has a different tool with the name `container-compose`, and a short name can select it.

### `container-compose` as a plugin of `container`

To use `container compose`, register the plugin after the installation. The plugin directory belongs to
root, so this step needs `sudo`, and `sudo` can ask for your password:

```bash
sudo "$(brew --prefix)/bin/container-compose" plugin install
```

Do it again after each `brew upgrade danieldonoghue/tap/container-compose`.

## Maintenance (a new release)

1. Publish the release of the tool. A signed release changes the binary, so do this step after the
   signature.
2. In the formula, change `url` and `sha256`. The `SHA256SUMS` file of the release gives the hash:

   ```bash
   curl -fsSL https://github.com/danieldonoghue/container-compose/releases/download/vX.Y.Z/SHA256SUMS
   ```

3. Test it:

   ```bash
   brew reinstall danieldonoghue/tap/container-compose && brew test danieldonoghue/tap/container-compose
   ```

   ```bash
   brew audit --strict --online --formula danieldonoghue/tap/container-compose
   ```

4. Commit and push. CI does the same checks on macOS.
