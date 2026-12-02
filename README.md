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

The formulas build from source on your Mac. Homebrew installs Go for the build. Homebrew shows the
warning `building from source is not supported!`, because the formulas have no bottles.

### `container-compose` as a plugin of `container`

To use `container compose`, register the plugin after the installation. The plugin directory belongs to
root, so this step needs `sudo`, and `sudo` can ask for your password. `brew info container-compose`
shows the commands. Do the last command
again after each `brew upgrade container-compose`.

## Maintenance (a new release)

1. Get the checksum of the source archive of the new tag:

   ```bash
   curl -fsSL https://github.com/danieldonoghue/container-compose/archive/refs/tags/vX.Y.Z.tar.gz | shasum -a 256
   ```

2. In the formula, change `url`, `sha256` and `TAG_COMMIT` (`git rev-parse --short=7 vX.Y.Z^{commit}`).
3. Test it:

   ```bash
   brew install --build-from-source danieldonoghue/tap/container-compose && brew test container-compose
   ```

   ```bash
   brew audit --strict --online --formula danieldonoghue/tap/container-compose
   ```

4. Commit and push. CI does the same checks on macOS.
