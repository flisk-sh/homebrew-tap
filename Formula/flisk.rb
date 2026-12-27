# Written by scripts/update-formula.sh. Do not edit by hand.
class Flisk < Formula
  desc "Run your whole app locally with one command"
  homepage "https://flisk.sh"
  version "1.4.99"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.99/flisk-darwin-arm64"
      sha256 "0c3866471e93c29e91aef5b6ba1d7ace50d81e62b0e32aaf1001cc9c7f9191c4"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.99/flisk-darwin-amd64"
      sha256 "ab49d107dd6256b7eddb97b794b5275af72b51a13795f6651026cc9186c7b8e9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.99/flisk-linux-arm64"
      sha256 "56e8aa8f8a5e18032c011b86ae5f3cf3c0e2b7f52088b9107eb0c83f07c68132"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.99/flisk-linux-amd64"
      sha256 "41890611751ea598a0e6d127ff2b72840eb08a5078f40b47968f9aa31e219e9e"
    end
  end

  resource "engine" do
    url "https://github.com/flisk-sh/releases/releases/download/v1.4.99/flisk-cli-engine.tar.gz"
    sha256 "0a568d8905696dbe75208960fd6af78e98f17595f257fcd1ad945b210cb67537"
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
