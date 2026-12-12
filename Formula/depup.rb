class Depup < Formula
  desc "Multi-language dependency updater CLI tool"
  homepage "https://github.com/owayo/depup"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/depup/releases/download/v26.12.104/depup-aarch64-apple-darwin.tar.gz"
      sha256 "0ab799f659ad351d21059ff1dab1ba04c79f0070c710429945ddbbf73fc13c08"
    else
      url "https://github.com/owayo/depup/releases/download/v26.12.104/depup-x86_64-apple-darwin.tar.gz"
      sha256 "28f8604a7b0554e4e078cf3f2a2358f202626826cad536b8ed9207d431db84fe"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/depup/releases/download/v26.12.104/depup-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7eb81fb40e634fa1db5175592fa3d26513f2c87d04927a31cb98e8899c76eee6"
    else
      url "https://github.com/owayo/depup/releases/download/v26.12.104/depup-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "22ffedc6ec1ad9527c8fe4fd88077d3b125742e67256ced090c71bc3a1e3a645"
    end
  end

  def install
    bin.install "depup"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/depup --version")
  end
end
