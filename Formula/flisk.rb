# Written by scripts/update-formula.sh. Do not edit by hand.
class Flisk < Formula
  desc "Run your whole app locally with one command"
  homepage "https://flisk.sh"
  version "1.4.96"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.96/flisk-darwin-arm64"
      sha256 "d4b5b140aae7af9677ffe4d27c2db9d9ac40c2f2ff9be179227890c2affc1543"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.96/flisk-darwin-amd64"
      sha256 "09302a3c2e4063a5c8710c8765740664797d71462684a7dcd09e25be4658dddd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.96/flisk-linux-arm64"
      sha256 "784514ea3a64bec2825d75bfb1f2e3ab729f6ca62130ced7bcc58074314b23b4"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.96/flisk-linux-amd64"
      sha256 "90b45660e986b03597bff0dcd273a8f2776537dc4f6c18a6bce70564ff4009f2"
    end
  end

  resource "engine" do
    url "https://github.com/flisk-sh/releases/releases/download/v1.4.96/flisk-cli-engine.tar.gz"
    sha256 "7da64b47cb82e9b6a7fef7aa204a5fa519d397249d38c6ee1cb93263f6f441bd"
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
