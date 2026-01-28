# Contributing to homebrew-tap

Thank you for your interest in contributing! This guide will help you submit new formulas or improvements.

## How to Contribute

### Reporting Issues

If you encounter problems with any formula:

1. Check if the issue already exists in [Issues](https://github.com/thornboo/homebrew-tap/issues)
2. If not, create a new issue with:
   - Formula name and version
   - Your macOS version and architecture (Intel/Apple Silicon)
   - Error messages or unexpected behavior
   - Steps to reproduce

### Submitting New Formulas

1. **Fork and Clone**
   ```bash
   git clone https://github.com/YOUR_USERNAME/homebrew-tap.git
   cd homebrew-tap
   ```

2. **Create Formula**
   - Place your formula in the `Formula/` directory
   - Name it `<package-name>.rb`
   - Follow Homebrew formula conventions

3. **Test Locally**
   ```bash
   # Test installation
   brew install --build-from-source ./Formula/<package-name>.rb

   # Test the installed package
   brew test <package-name>

   # Audit the formula
   brew audit --strict <package-name>
   ```

4. **Submit Pull Request**
   - Create a new branch: `git checkout -b add-<package-name>`
   - Commit your changes: `git commit -m "Add <package-name> formula"`
   - Push to your fork: `git push origin add-<package-name>`
   - Open a Pull Request

### Formula Guidelines

- **Use official releases**: Link to official GitHub releases or stable URLs
- **Include SHA256**: Always provide checksums for security
- **Add descriptions**: Write clear, concise descriptions
- **Test blocks**: Include a `test do` block to verify installation
- **License**: Specify the software license
- **Multi-platform**: Support both Intel and Apple Silicon when possible

### Example Formula Structure

```ruby
class YourPackage < Formula
  desc "Brief description of your package"
  homepage "https://github.com/username/project"
  license "MIT"
  version "1.0.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/username/project/releases/download/v1.0.0/package-aarch64-apple-darwin.tar.gz"
      sha256 "your-sha256-here"
    else
      url "https://github.com/username/project/releases/download/v1.0.0/package-x86_64-apple-darwin.tar.gz"
      sha256 "your-sha256-here"
    end
  end

  def install
    bin.install "your-binary"
  end

  test do
    system "#{bin}/your-binary", "--version"
  end
end
```

### Updating Existing Formulas

When updating a formula to a new version:

1. Update the `version` field
2. Update the download URLs
3. Update all SHA256 checksums
4. Test the new version locally
5. Submit a PR with title: `Update <package-name> to <version>`

### Code Style

- Use 2 spaces for indentation
- Follow Ruby style conventions
- Keep formulas simple and readable
- Add comments for complex logic

## Getting Help

- Check [Homebrew Formula Cookbook](https://docs.brew.sh/Formula-Cookbook)
- Ask questions in Issues
- Review existing formulas for examples

## License

By contributing, you agree that your contributions will be licensed under the MIT License.
