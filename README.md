# homebrew-tap

Personal Homebrew Tap repository for custom software packages.

## Quick Start

### Add Tap

```bash
brew tap thornboo/tap
```

### Install Packages

```bash
brew install <package-name>
```

## Available Packages

| Package | Description | Project |
|---------|-------------|---------|
| [ekko](https://github.com/thornboo/ekko) | Unified CLI for managing AI coding tools | [thornboo/ekko](https://github.com/thornboo/ekko) |

## Usage

After installation, you can use the installed commands directly:

```bash
# Example: Show help for a package
<package-name> --help
```

## Update

```bash
# Update tap repository
brew update

# Upgrade all installed packages
brew upgrade

# Upgrade specific package
brew upgrade <package-name>
```

## Uninstall

```bash
# Uninstall specific package
brew uninstall <package-name>

# Remove tap (optional)
brew untap thornboo/tap
```

## License

MIT License - See [LICENSE](LICENSE) file for details
