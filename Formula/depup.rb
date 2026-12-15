class Depup < Formula
  desc "Multi-language dependency updater CLI tool"
  homepage "https://github.com/owayo/depup"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/depup/releases/download/v26.12.108/depup-aarch64-apple-darwin.tar.gz"
      sha256 "c964726bf7bb598e9d16ac0e95f0b57d0b4c09984efb054e2b6b2b8b71b75678"
    else
      url "https://github.com/owayo/depup/releases/download/v26.12.108/depup-x86_64-apple-darwin.tar.gz"
      sha256 "7e068fd5aea91a125274674572b47d02c943e0bdfb69fa11d12da759d0339ea6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/depup/releases/download/v26.12.108/depup-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1ad5e8fe49cadb2932e20865663b6320320c689ced8004cab0f0cd7fd52f5f44"
    else
      url "https://github.com/owayo/depup/releases/download/v26.12.108/depup-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eb5e4b2fc91f4eaf48239e4e9de179faac4a7052452865c6d1f2b4d879d9d6a1"
    end
  end

  def install
    bin.install "depup"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/depup --version")
  end
end
