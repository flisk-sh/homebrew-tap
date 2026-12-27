# Written by scripts/update-formula.sh. Do not edit by hand.
class Flisk < Formula
  desc "Run your whole app locally with one command"
  homepage "https://flisk.sh"
  version "1.4.98"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.98/flisk-darwin-arm64"
      sha256 "4720df25ef4de46a2beee7d8b050e2ed7bd4c1d0c962194514a68c59f02dafb3"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.98/flisk-darwin-amd64"
      sha256 "41db27d7b1ac907759e996ccf45a042f1a11d6a015f47f814ba2c540c4a311a3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.98/flisk-linux-arm64"
      sha256 "be0bb4233bc9d3bf4a8f8c39484a4cc5e09e0f047eca48b31ce5a681198dcdea"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.98/flisk-linux-amd64"
      sha256 "023007cf3055a1288cd71d67f3a81ce5ce7f53c5846caacaebc544693e0bb890"
    end
  end

  resource "engine" do
    url "https://github.com/flisk-sh/releases/releases/download/v1.4.98/flisk-cli-engine.tar.gz"
    sha256 "58911eecf4cac8c57cc5967a71b458939976bd64345cf32d3b8817cb0df317c8"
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
