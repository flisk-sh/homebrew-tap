# Written by scripts/update-formula.sh. Do not edit by hand.
class Flisk < Formula
  desc "Run your whole app locally with one command"
  homepage "https://flisk.sh"
  version "1.4.84"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.84/flisk-darwin-arm64"
      sha256 "453a285d7165b5fe9487a09a78d8d95b517eb63b74916393bc4b3bbeb90de6eb"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.84/flisk-darwin-amd64"
      sha256 "e0d40aac3979e8dcfa79c8c78ce2fb6f0e9a235e223849fa8bd1da6eb713bf71"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.84/flisk-linux-arm64"
      sha256 "9217220a1776e4c494397119f8fe399eac9b89e968193a810a32d56050d71b72"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.84/flisk-linux-amd64"
      sha256 "5c48c3f1fd36a1ccfbff3154a03cba0553ae00395c79152f78523a517682b8a1"
    end
  end

  resource "engine" do
    url "https://github.com/flisk-sh/releases/releases/download/v1.4.84/flisk-cli-engine.tar.gz"
    sha256 "15be2aa3e971a8dca8e79120b98b1442a5fe40ff48875539955ba67d69bb8d61"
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
