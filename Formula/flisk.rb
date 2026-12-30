# Written by scripts/update-formula.sh. Do not edit by hand.
class Flisk < Formula
  desc "Run your whole app locally with one command"
  homepage "https://flisk.sh"
  version "1.4.104"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.104/flisk-darwin-arm64"
      sha256 "11884253d79207d34be610a8f999a091a3296b42f00f2b1e1ace43ed13990e10"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.104/flisk-darwin-amd64"
      sha256 "156398a5b2cccf310b0e7bbc7fbfb2f07c1da758f967a4b4cd6152c73c112ed8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.104/flisk-linux-arm64"
      sha256 "0e34890e649624b0f1bec080144be7725fb12ba0f93a2370be23fc804893444f"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.104/flisk-linux-amd64"
      sha256 "976ae0b08e79930d6db8b89533207c08a0d8ddb9213f7ba75cfa03068221969c"
    end
  end

  resource "engine" do
    url "https://github.com/flisk-sh/releases/releases/download/v1.4.104/flisk-cli-engine.tar.gz"
    sha256 "6da75422a6ace22b830051b4e2349f3f58d38ff291f218944e1582f3540217eb"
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
