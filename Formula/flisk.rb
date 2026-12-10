# Written by scripts/update-formula.sh. Do not edit by hand.
class Flisk < Formula
  desc "Run your whole app locally with one command"
  homepage "https://flisk.sh"
  version "1.4.83"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.83/flisk-darwin-arm64"
      sha256 "236f4eb9a36e8c9f7d4b9d3b63a95e9433e7641d870b3f6b56988761616fe062"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.83/flisk-darwin-amd64"
      sha256 "67a8520bbef45e8cbcb734bc93a3e2c824daf4af8071531195df5ddac0c307fa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.83/flisk-linux-arm64"
      sha256 "71da716c0947e357ff91c2f284ba6a3d4750091f5885d93eb5e94e3e4357c06e"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.83/flisk-linux-amd64"
      sha256 "5369f058d20ba1f595d83f2914a81288a02ff86b46ae4c057317ab0650fa2c05"
    end
  end

  resource "engine" do
    url "https://github.com/flisk-sh/releases/releases/download/v1.4.83/flisk-cli-engine.tar.gz"
    sha256 "673d5c30135524c26acca1575345cc45fec6435469d98b46dd9f63971375362f"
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
