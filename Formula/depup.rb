class Depup < Formula
  desc "Multi-language dependency updater CLI tool"
  homepage "https://github.com/owayo/depup"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/depup/releases/download/v26.11.106/depup-aarch64-apple-darwin.tar.gz"
      sha256 "c99cda8997029ac8bfe8664bf53090485c39bb2cbe893e8cffe16f3daeacf5fe"
    else
      url "https://github.com/owayo/depup/releases/download/v26.11.106/depup-x86_64-apple-darwin.tar.gz"
      sha256 "78e9fa219adf10d2443c893275be1f1e4cc9441c74c4660068d11649f3d52c50"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/depup/releases/download/v26.11.106/depup-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "41e5b49e16d9bf966c69332b4e686c0179e2e962c12723d6fc15e1bb2f9ae418"
    else
      url "https://github.com/owayo/depup/releases/download/v26.11.106/depup-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7e458ef4ddc195dfd207eec33bc037d41ae9589be7a1ef69a5fd2b2fd2c789d1"
    end
  end

  def install
    bin.install "depup"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/depup --version")
  end
end
