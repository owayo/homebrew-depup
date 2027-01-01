class Depup < Formula
  desc "Multi-language dependency updater CLI tool"
  homepage "https://github.com/owayo/depup"
  license "MIT"

  on_macos do
    url "https://github.com/owayo/depup/releases/download/v27.1.100/depup-27.1.100-aarch64-apple-darwin.tar.gz"
    sha256 "40a0846316f042938e929918b445437fd3f2d57601a481f5a84fac3f1884ecef"
    depends_on arch: :arm64
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/depup/releases/download/v27.1.100/depup-27.1.100-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4fa32e815841513a6a1c6493a9ed3e512ea7229308c74ef6b261c2e1bbd1984a"
    else
      url "https://github.com/owayo/depup/releases/download/v27.1.100/depup-27.1.100-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2666b3d00716ed5c8f517406f2775653a0d4817f8d63d2ecb19434a3856e824f"
    end
  end

  def install
    bin.install "depup"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/depup --version")
  end
end
