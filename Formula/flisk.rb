# Written by scripts/update-formula.sh. Do not edit by hand.
class Flisk < Formula
  desc "Run your whole app locally with one command"
  homepage "https://flisk.sh"
  version "1.4.92"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.92/flisk-darwin-arm64"
      sha256 "7e1afe385c5e0d93cffcbd31565639d8396db0b2ba33b706bd03fea5498a8115"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.92/flisk-darwin-amd64"
      sha256 "03f253b290282c2906fc99ac06c79983ac48d887cdbf54fa386b5d7a3bd756d7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.92/flisk-linux-arm64"
      sha256 "0d07bcf443c149bb062f1e9eee8eb11102090d843a94088ef52d1b5c579ae7bc"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.92/flisk-linux-amd64"
      sha256 "1b32468be6750ae9a7a0f71a64ee7e21f6c51ab3566f283ecb5fea8e673ddb19"
    end
  end

  resource "engine" do
    url "https://github.com/flisk-sh/releases/releases/download/v1.4.92/flisk-cli-engine.tar.gz"
    sha256 "6ca82e339904c76c58835de67366566befa2d5b622abba6570afcdfd38a1fe3a"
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
