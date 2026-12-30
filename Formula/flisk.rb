# Written by scripts/update-formula.sh. Do not edit by hand.
class Flisk < Formula
  desc "Run your whole app locally with one command"
  homepage "https://flisk.sh"
  version "1.4.103"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.103/flisk-darwin-arm64"
      sha256 "509f51c612d194d65c4755be0aad08f69f0209d345d9f64e4a00d8bdce684823"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.103/flisk-darwin-amd64"
      sha256 "bd4e95cb06ea232ca227e95b33d09b9d7243c8901f5c70b1a9dc4288d143dd59"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.103/flisk-linux-arm64"
      sha256 "4fcb02b494bdd49c314fa08560bf4d03dca42fd6bf09897275215a4e59f7b8e7"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.103/flisk-linux-amd64"
      sha256 "ef1484489cc70007c15ea096e2b88c1f0505c26303cd3df67606c3febe554e7f"
    end
  end

  resource "engine" do
    url "https://github.com/flisk-sh/releases/releases/download/v1.4.103/flisk-cli-engine.tar.gz"
    sha256 "da1fa8d1005315b0cf6b36bea1cf3d0d60a7c0628a43525133dab5bc1322aebb"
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
