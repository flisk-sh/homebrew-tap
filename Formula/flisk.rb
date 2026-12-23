# Written by scripts/update-formula.sh. Do not edit by hand.
class Flisk < Formula
  desc "Run your whole app locally with one command"
  homepage "https://flisk.sh"
  version "1.4.90"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.90/flisk-darwin-arm64"
      sha256 "c51a72481e0ba68e54cd77b6eb0f4263b46d47ca30f22661021c9f4daf94c961"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.90/flisk-darwin-amd64"
      sha256 "42bce614723af8d2a53dafaea8c5cb3a9f720d4143543ac244bf2616927946d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.90/flisk-linux-arm64"
      sha256 "6aaa6b7b8bc01008fa69561f5a8f6b91ff732a53d3bbd9ba0f42963cbd6d2de5"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.90/flisk-linux-amd64"
      sha256 "86ed6e7b9ff079d72528912c5752a59a485b1b5dc59854ddcc63f3b53dbea1da"
    end
  end

  resource "engine" do
    url "https://github.com/flisk-sh/releases/releases/download/v1.4.90/flisk-cli-engine.tar.gz"
    sha256 "fdeade55417946108a95690c899da794a8fc8e9dd2ab692bab9317371894002a"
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
