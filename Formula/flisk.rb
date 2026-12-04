# Written by scripts/update-formula.sh. Do not edit by hand.
class Flisk < Formula
  desc "Run your whole app locally with one command"
  homepage "https://flisk.sh"
  version "1.4.79"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.79/flisk-darwin-arm64"
      sha256 "e4b3cf8d235deb64240db3d4236e5575c3324cb5c98eab5fb2e99418064eb2d8"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.79/flisk-darwin-amd64"
      sha256 "a1943b27ac41a99f2c29136f3097fb7a5d4e948394c11af1bb5357817e97c800"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.79/flisk-linux-arm64"
      sha256 "4e3569fa4a523ba384680fb3b9821165161cf328b84355a5de0cde7a9ff9cbaf"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.79/flisk-linux-amd64"
      sha256 "9e4e6bb0ec86afdff0050d5280c821c7633a375bac84d9471df4ff5735a4302a"
    end
  end

  resource "engine" do
    url "https://github.com/flisk-sh/releases/releases/download/v1.4.79/flisk-cli-engine.tar.gz"
    sha256 "ceaeed08bbf86fa18492051a7c824dd675a6b4f97d9087ad898ac88c92321969"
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
