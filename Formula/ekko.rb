class Ekko < Formula
    desc "Unified CLI for managing AI coding tools (Codex, Claude Code, Gemini CLI)"
    homepage "https://github.com/thornboo/ekko"
    license "MIT"
    version "0.1.0"

    on_macos do
      if Hardware::CPU.arm?
        url "https://github.com/thornboo/ekko/releases/download/v0.1.0/ekko-v0.1.0-aarch64-apple-darwin.tar.gz"
        sha256 "ec0fbaf95ae1c1933b4cc3e085d7793e99259a5605098be3def96c4f2afad402"
      else
        url "https://github.com/thornboo/ekko/releases/download/v0.1.0/ekko-v0.1.0-x86_64-apple-darwin.tar.gz"
        sha256 "096e2ffdeeefb6946b38584328a82468539777e7c2cc64f8cef922235b049271"
      end
    end

    on_linux do
      url "https://github.com/thornboo/ekko/releases/download/v0.1.0/ekko-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c7588ed69e70148b89694a981273edc382ba5cb470cd8f81f68b82368ed3292a"
    end

    def install
      bin.install "ekko"
    end

    test do
      system "#{bin}/ekko", "--help"
    end
  end
