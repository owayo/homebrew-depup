class Depup < Formula
  desc "Multi-language dependency updater CLI tool"
  homepage "https://github.com/owayo/depup"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/depup/releases/download/v26.11.107/depup-aarch64-apple-darwin.tar.gz"
      sha256 "39b051f846878ef5cfa03e1fe6145ba5830ef1153633f093fcf23728c0ed6069"
    else
      url "https://github.com/owayo/depup/releases/download/v26.11.107/depup-x86_64-apple-darwin.tar.gz"
      sha256 "e33fa7f4e0708ab5f0ce3d653afc8309b8010e2ae4fcf1981d1a644505c18dae"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/depup/releases/download/v26.11.107/depup-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "188577fbfda87553fc88b639ce40df6c0cdf7fe5f7d47b21784b2b1a3790858e"
    else
      url "https://github.com/owayo/depup/releases/download/v26.11.107/depup-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bc56e0a9f4b980a5808909971da9cc4dc97bb57bddb9b99a82ec89f6e8d78af8"
    end
  end

  def install
    bin.install "depup"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/depup --version")
  end
end
