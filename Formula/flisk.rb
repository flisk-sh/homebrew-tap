# Written by scripts/update-formula.sh. Do not edit by hand.
class Flisk < Formula
  desc "Run your whole app locally with one command"
  homepage "https://flisk.sh"
  version "1.4.82"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.82/flisk-darwin-arm64"
      sha256 "a97b00f9be05945a042c17163980657339ded66ee7da087f61dcbcc486fd870a"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.82/flisk-darwin-amd64"
      sha256 "9f975388142ffec65750b746e486ddff0f67fd4381206fea8e1e91cf89556849"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.82/flisk-linux-arm64"
      sha256 "22afefaad88a4ab74789fca5a6cf2564154fd4e76836105608770babe17709cc"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.82/flisk-linux-amd64"
      sha256 "f88d40850c1f6fe00ba287d11517a45d92d1526fd165bad00ba84364a03eb006"
    end
  end

  resource "engine" do
    url "https://github.com/flisk-sh/releases/releases/download/v1.4.82/flisk-cli-engine.tar.gz"
    sha256 "219ffcf0efb9b2380b9326a0f90fad139d6160e8674f94ca0418adcedf4215d2"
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
