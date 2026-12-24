# Written by scripts/update-formula.sh. Do not edit by hand.
class Flisk < Formula
  desc "Run your whole app locally with one command"
  homepage "https://flisk.sh"
  version "1.4.91"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.91/flisk-darwin-arm64"
      sha256 "f0cb8e0e8b1124e186a49a8f419f71bb60be52e4e9c416836ab9fdf8e96394a9"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.91/flisk-darwin-amd64"
      sha256 "a624827985ba15ee8909ac0c48f42403cb83c6dd8f3693b5e36ba155a68aa726"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.91/flisk-linux-arm64"
      sha256 "e89ed9d3f30b961807ea4256408aceba42abca5227a79355edd5183aad544799"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.91/flisk-linux-amd64"
      sha256 "fed02aa3163b11ea4bf343e61020eaf5a5f8c2c5c0bcd7b5677c449336bf3e22"
    end
  end

  resource "engine" do
    url "https://github.com/flisk-sh/releases/releases/download/v1.4.91/flisk-cli-engine.tar.gz"
    sha256 "60befe5c6d6afaa5311a193f27e6f1ebfa7e50cda9a3567cea18a2b2fd2927d3"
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
