# mise-blood

A [mise](https://mise.jdx.dev) tool plugin for the [Blood programming language](https://blood-lang.org).
It installs the official release archives from [anomalyco/blood](https://github.com/anomalyco/blood)
and verifies them against the release's `SHA256SUMS.txt`. This is a community plugin, not affiliated
with the Blood project.

## Install

```sh
mise plugin install blood https://github.com/barelyhuman/mise-blood
mise use -g blood@latest
blood --version
```

List versions with `mise ls-remote blood`, or pin one per project with `mise use blood@X.Y.Z`.

## Requirements

| Platform      | Needs                               |
| ------------- | ----------------------------------- |
| macOS 15+ arm64 | Xcode Command Line Tools          |
| Linux x86_64  | glibc 2.27+, Clang 16+, Intel Haswell, AMD Zen or newer CPU |
| Linux arm64   | glibc 2.27+, Clang 16+              |

Set `BLOOD_CPU=generic` to build programs that also run on older CPUs.

Intel Macs and Windows are not supported by this plugin.

## Project compiler pins

Blood has its own version pin (`toolchain: "X.Y.Z"` in `workspace.blood` or `package.blood`). If it
differs from the version mise selected, `blood` switches to the pinned one, downloading it outside
mise if needed. To always use the mise version:

```toml
# mise.toml
[env]
BLOOD_TOOLCHAIN = "local"
```

Set `BLOOD_TOOLCHAIN_AUTO = "0"` instead to get an error rather than a download. `blood update` and
`blood toolchain default` manage `~/.blood`, not mise installs; use `mise upgrade blood`.

## Development

```sh
mise run ci
```

## License

MIT
