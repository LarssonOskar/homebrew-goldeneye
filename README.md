# Homebrew GoldenEye Tracert

Homebrew tap for [goldeneye-tracert](https://github.com/LarssonOskar/goldeneye-tracert) —
a real traceroute visualized as the satellite-uplink terminal from *GoldenEye*.

## Install

Homebrew 7 requires third-party taps to be trusted explicitly:

```sh
brew tap LarssonOskar/goldeneye
brew trust LarssonOskar/goldeneye
brew install goldeneye-tracert
```

The formula installs the native Blood binary on macOS (Apple Silicon and
Intel) and Linux (x86-64 and arm64), with no Node.js runtime dependency.

Then run:

```sh
goldeneye-tracert --demo
goldeneye-tracert 8.8.8.8
```

## Alternative install without Homebrew

macOS Apple Silicon users can install the latest native binary with the
checksummed curl installer:

```sh
curl -fsSL https://github.com/LarssonOskar/goldeneye-tracert/releases/latest/download/install.sh | sh
```

## Upgrade

```sh
brew update
brew upgrade goldeneye-tracert
```

## Development

Release builds are produced by the `Blood builds` GitHub Actions workflow in
`LarssonOskar/goldeneye-tracert`. For local development, use the curl installer
or build from source as described in the main README.

The formula lives in [`Formula/goldeneye-tracert.rb`](Formula/goldeneye-tracert.rb).
