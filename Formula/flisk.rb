# Written by scripts/update-formula.sh. Do not edit by hand.
class Flisk < Formula
  desc "Run your whole app locally with one command"
  homepage "https://flisk.sh"
  version "1.4.106"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.106/flisk-darwin-arm64"
      sha256 "002fcc7d2f490cb8834750820f44abbcca42156c0619cf508a1ab000dba9e68d"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.106/flisk-darwin-amd64"
      sha256 "2add06e6f77623b93881d58486937bdc4af3307c778e6c94f7286daff2ad4906"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.106/flisk-linux-arm64"
      sha256 "d80ceae2f0acd21963fbefabd52bd36044fbc4398bcb1baae38f8985588cd805"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.106/flisk-linux-amd64"
      sha256 "fccb9bc72278811eb567fe7a1109391b1605dd5f0ef066359d93bc3e1dfe906a"
    end
  end

  resource "engine" do
    url "https://github.com/flisk-sh/releases/releases/download/v1.4.106/flisk-cli-engine.tar.gz"
    sha256 "0b45f4728800d075491716b7fc860b07a9930b48ca921cd6b99da5b888edfafc"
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
