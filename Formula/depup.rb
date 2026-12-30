class Depup < Formula
  desc "Multi-language dependency updater CLI tool"
  homepage "https://github.com/owayo/depup"
  license "MIT"

  on_macos do
    url "https://github.com/owayo/depup/releases/download/v26.12.116/depup-26.12.116-aarch64-apple-darwin.tar.gz"
    sha256 "1f8721179df8f235893ba7cb4d85b3c46c700cd32c0edbe38c4170825de13050"
    depends_on arch: :arm64
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/depup/releases/download/v26.12.116/depup-26.12.116-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8b34699ade6f8b50c4626de9c6b622d37abf3c198e5ecf8b912d39b34111a7a6"
    else
      url "https://github.com/owayo/depup/releases/download/v26.12.116/depup-26.12.116-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "192e510986475a9ba9e62457b2d96992438571b91efaf3f2b52d4842385978d0"
    end
  end

  def install
    bin.install "depup"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/depup --version")
  end
end
