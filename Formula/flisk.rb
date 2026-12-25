# Written by scripts/update-formula.sh. Do not edit by hand.
class Flisk < Formula
  desc "Run your whole app locally with one command"
  homepage "https://flisk.sh"
  version "1.4.94"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.94/flisk-darwin-arm64"
      sha256 "aa6ba9a4e734452ed55e032e2df5bdca6a17831b08a3ab50017e3058fb655a69"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.94/flisk-darwin-amd64"
      sha256 "9bc6ada55550447c015ba25461ecf228e9867bc2dba94a3f23c3cce0406a74ca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.94/flisk-linux-arm64"
      sha256 "8d1b5a9f440e8269ffbc4ec8c511288e9993e757a61f929f5a4b45589f5a2e57"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.94/flisk-linux-amd64"
      sha256 "0eb221d106b25d25b867063c9bdaedf1fd07fb688f1f5b63cc919f43ef638db6"
    end
  end

  resource "engine" do
    url "https://github.com/flisk-sh/releases/releases/download/v1.4.94/flisk-cli-engine.tar.gz"
    sha256 "48d97933d9da5363cd2bca7ff300b507aa328cadeb191d1068b22a71c681980e"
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
