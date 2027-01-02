# Written by scripts/update-formula.sh. Do not edit by hand.
class Flisk < Formula
  desc "Run your whole app locally with one command"
  homepage "https://flisk.sh"
  version "1.4.107"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.107/flisk-darwin-arm64"
      sha256 "6887033473e9f183423de143c6ea19b2263df86d460f87321f7844cb4abdbd87"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.107/flisk-darwin-amd64"
      sha256 "eb5edeb65186f2678161a5cea3b4e01d52e760f4877f1e6e21ba63c50d5536db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.107/flisk-linux-arm64"
      sha256 "a5d4ee86f091649a5f52f9754b631bcc99b411bf984fccc4c6b68fd38359973f"
    end
    on_intel do
      url "https://github.com/flisk-sh/releases/releases/download/v1.4.107/flisk-linux-amd64"
      sha256 "02272971f3c68bfb5bcb163a46f069eb0abdc9b3b0a4820c2be86cbc8cb89bad"
    end
  end

  resource "engine" do
    url "https://github.com/flisk-sh/releases/releases/download/v1.4.107/flisk-cli-engine.tar.gz"
    sha256 "dc514309ba753ea014f8288ab4ca68cbc69ec65642b374102fdbc4aea085a06b"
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
