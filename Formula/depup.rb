class Depup < Formula
  desc "Multi-language dependency updater CLI tool"
  homepage "https://github.com/owayo/depup"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/depup/releases/download/v26.12.101/depup-aarch64-apple-darwin.tar.gz"
      sha256 "f69dfc7795f5e17123d1d2765f4330e42125c4272fd04f0525494738cf57501e"
    else
      url "https://github.com/owayo/depup/releases/download/v26.12.101/depup-x86_64-apple-darwin.tar.gz"
      sha256 "72304e30aed8fcc6e0613b7d68e016636963bd447486b35ee002e0e0f89d7ac0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/depup/releases/download/v26.12.101/depup-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f4c6275e7ae1a9bfb0741cfc3167d4c2cdbb27b1daf4a437c27fa771e86e5ffc"
    else
      url "https://github.com/owayo/depup/releases/download/v26.12.101/depup-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0098efeb6252b9f9a634b2fa9df5fe932f9d7967b3be17afb8657a73b8a8814a"
    end
  end

  def install
    bin.install "depup"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/depup --version")
  end
end
