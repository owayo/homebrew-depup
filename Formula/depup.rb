class Depup < Formula
  desc "Multi-language dependency updater CLI tool"
  homepage "https://github.com/owayo/depup"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/depup/releases/download/v26.11.108/depup-aarch64-apple-darwin.tar.gz"
      sha256 "1697aa07d398a3dab8f95f3b6e548690bc55e279fa80ecee4671c136673e249c"
    else
      url "https://github.com/owayo/depup/releases/download/v26.11.108/depup-x86_64-apple-darwin.tar.gz"
      sha256 "cf1bc1a1d944d6742d8bc825bbd6f88995154387d86a4ecfc88c605a9eecacef"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/depup/releases/download/v26.11.108/depup-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "00b229aac1b9e461f02d0ed471845d3cae7f2020c8c5d6dc5b6c97e11482be12"
    else
      url "https://github.com/owayo/depup/releases/download/v26.11.108/depup-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9d1a000cf4712ec815b30f1bc2e478ca349bd2e94acf34a1f1501403dec6cb6e"
    end
  end

  def install
    bin.install "depup"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/depup --version")
  end
end
