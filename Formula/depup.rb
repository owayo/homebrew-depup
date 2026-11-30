class Depup < Formula
  desc "Multi-language dependency updater CLI tool"
  homepage "https://github.com/owayo/depup"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/depup/releases/download/v26.12.100/depup-aarch64-apple-darwin.tar.gz"
      sha256 "6145bc15aca793a5f8a95e818cc9e4131829e49fb2ad804e9c94099760621bd5"
    else
      url "https://github.com/owayo/depup/releases/download/v26.12.100/depup-x86_64-apple-darwin.tar.gz"
      sha256 "a44e2c1f0db6b697cfddb08069616db86fa2a1555bb6617937e4daa26c5a9fd0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/depup/releases/download/v26.12.100/depup-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d63379bba7b6231f40d95228e40b033e1a113cefa6df7b745fa1c1715eca47c3"
    else
      url "https://github.com/owayo/depup/releases/download/v26.12.100/depup-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "465ef37007f8dbce1aa9e0249bb12a4171f47731fd5c2c705c0147de435e19ae"
    end
  end

  def install
    bin.install "depup"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/depup --version")
  end
end
