# Written by scripts/update-formula.sh. Do not edit by hand.
class Flisk < Formula
  desc "Run your whole app locally with one command"
  homepage "https://flisk.sh"
  version "1.4.81"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.81/flisk-darwin-arm64"
      sha256 "b41bf931ec9b26ab9fc52315a53d2763440c38af8152699d4b684258d9b89488"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.81/flisk-darwin-amd64"
      sha256 "f8c58845946dea125a69f86ff8b3348d3522dad07a4e07a73604f2d8d2fbe76d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.81/flisk-linux-arm64"
      sha256 "b816a4235403458cd5eaa741558acdc4518769ecd4105d531d3af9e536884fd4"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.81/flisk-linux-amd64"
      sha256 "df4984412a47cf32f58e95ba58c9ca62cb31dd70c3273a232fa6fe03c84509ac"
    end
  end

  resource "engine" do
    url "https://github.com/flisk-sh/releases/releases/download/v1.4.81/flisk-cli-engine.tar.gz"
    sha256 "52b1ecd18891524bf2e596a9aca5be7ab7efcd8353f342256f28552035779193"
  end

  # The binary carries its program after the executable, so it must not be stripped.
  skip_clean "libexec"

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    libexec.install "flisk-#{os}-#{arch}" => "flisk"
    chmod 0755, libexec/"flisk"
    (libexec/"flisk-cli").install resource("engine")
    # A wrapper, not a symlink: the binary finds flisk-cli next to its own path.
    bin.write_exec_script libexec/"flisk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/flisk --version")
    assert_path_exists libexec/"flisk-cli/shared-platform-engineering/docker-templates"
  end
end
