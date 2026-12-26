# Written by scripts/update-formula.sh. Do not edit by hand.
class Flisk < Formula
  desc "Run your whole app locally with one command"
  homepage "https://flisk.sh"
  version "1.4.97"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.97/flisk-darwin-arm64"
      sha256 "81df68ac8e92af4f42230b2968d3cc14e06caac5573560377221dff3c55036c7"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.97/flisk-darwin-amd64"
      sha256 "94342f811d2ce3c25552852029abd50a55c08033c2fc23881c63dfb6c9a1dd87"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.97/flisk-linux-arm64"
      sha256 "caa7becd4bbade9b96b56c22addc5c997e5c08516887c51fbdbf2fefce1edb56"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.97/flisk-linux-amd64"
      sha256 "5b7afd33e95b892dce18f87940ca152741cc2e337d6591b4831d567adf8f3634"
    end
  end

  resource "engine" do
    url "https://github.com/flisk-sh/releases/releases/download/v1.4.97/flisk-cli-engine.tar.gz"
    sha256 "8f6f87e5dd4e225628efa44f8182e412a3c52621a94e1ac455f1e5728f9e4479"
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
