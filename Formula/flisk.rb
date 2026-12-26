# Written by scripts/update-formula.sh. Do not edit by hand.
class Flisk < Formula
  desc "Run your whole app locally with one command"
  homepage "https://flisk.sh"
  version "1.4.95"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.95/flisk-darwin-arm64"
      sha256 "b0e4ff50f1f6f0f5e09b1df7dfd3b2d60985b5c908f0ce35335b70f80a987fc1"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.95/flisk-darwin-amd64"
      sha256 "4994ea4114de01dc2dee3cd24cf59cf07589f15236cae4425eb1d3a1236b65c0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.95/flisk-linux-arm64"
      sha256 "2897eef925f1e35a71d9186dec68adf018365cecdec562263776c430716d1ac0"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.95/flisk-linux-amd64"
      sha256 "d399b0f9bd51be77ebee5f8f271f3499732568cd6acd2ba0427572ea38a08923"
    end
  end

  resource "engine" do
    url "https://github.com/flisk-sh/releases/releases/download/v1.4.95/flisk-cli-engine.tar.gz"
    sha256 "1378458795525a6c494d9e8ac96e4ec0679d6ff489a711d18d532a3b0ea986d9"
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
