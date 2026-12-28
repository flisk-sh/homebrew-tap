# Written by scripts/update-formula.sh. Do not edit by hand.
class Flisk < Formula
  desc "Run your whole app locally with one command"
  homepage "https://flisk.sh"
  version "1.4.102"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.102/flisk-darwin-arm64"
      sha256 "32e3ed4877c8f61a0abc548ffec2d73f6bafc194965a6fdc842b3c839e4bb015"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.102/flisk-darwin-amd64"
      sha256 "34e962ba21052e894698e30d51b2ada30c0c2bac109ba67d57d5171a57a3dc96"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.102/flisk-linux-arm64"
      sha256 "0e208bb811b674ec9bfd96379abf50d71b1694cff17cdd65d498df5ffbba0327"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.102/flisk-linux-amd64"
      sha256 "8aab054803a9fb06a25f05ae3b39949cfc8b16cacb164a64c34b8c099629d312"
    end
  end

  resource "engine" do
    url "https://github.com/flisk-sh/releases/releases/download/v1.4.102/flisk-cli-engine.tar.gz"
    sha256 "a3afba2c9f6b7b6a403959e0d5c20f619e4e53ce8fb51982c7f0f34f64333558"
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
