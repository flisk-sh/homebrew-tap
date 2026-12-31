# Written by scripts/update-formula.sh. Do not edit by hand.
class Flisk < Formula
  desc "Run your whole app locally with one command"
  homepage "https://flisk.sh"
  version "1.4.105"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.105/flisk-darwin-arm64"
      sha256 "58e48787842fb67bc27df3e4c21cf0bce75d0eb7652611b32f4a129fcd51aadc"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.105/flisk-darwin-amd64"
      sha256 "e210fd1a3028bed55d0d80afd48a439b08a7b54a983fc143447bc6a2075049ea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.105/flisk-linux-arm64"
      sha256 "f6b4044d41fdc5e990e5cf0effeec88e6463438f91dadcabee0ae770ebe46729"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.105/flisk-linux-amd64"
      sha256 "1721a5ee345f2fc220e5ed98a2a989fe7b59dd0b8db61ab4111fe013bde5ce6b"
    end
  end

  resource "engine" do
    url "https://github.com/flisk-sh/releases/releases/download/v1.4.105/flisk-cli-engine.tar.gz"
    sha256 "2780c7cc7ef69dfb89450eed822d0dc378bd05db67797210df75dd3eaea1df9b"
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
