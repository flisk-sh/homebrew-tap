# Written by scripts/update-formula.sh. Do not edit by hand.
class Flisk < Formula
  desc "Run your whole app locally with one command"
  homepage "https://flisk.sh"
  version "1.4.100"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.100/flisk-darwin-arm64"
      sha256 "09c27530705aa621f60dc11b9eb514765beecd8411db62bcaf8cbad9501a3044"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.100/flisk-darwin-amd64"
      sha256 "24aef96e79b425d33ab87685b4bfd9ada3cbac5cab181baced599bda87eb3a5f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.100/flisk-linux-arm64"
      sha256 "11a57e98827369e9c8f204f57109c1731f3e79b1c7c2adb673da3d4e04a16dfb"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.100/flisk-linux-amd64"
      sha256 "6e25aea27cd1e496d722422e741a27943c9dc136ac808acae473342d666ee42d"
    end
  end

  resource "engine" do
    url "https://github.com/flisk-sh/releases/releases/download/v1.4.100/flisk-cli-engine.tar.gz"
    sha256 "ff5260887de30a1ad4ce17171e1d0bffe5fc349a96008f665e7f5d660cb5fb0a"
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
