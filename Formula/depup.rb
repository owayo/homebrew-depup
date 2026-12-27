class Depup < Formula
  desc "Multi-language dependency updater CLI tool"
  homepage "https://github.com/owayo/depup"
  license "MIT"

  on_macos do
    url "https://github.com/owayo/depup/releases/download/v26.12.115/depup-26.12.115-aarch64-apple-darwin.tar.gz"
    sha256 "d50c208b8782acc8c50f9300a79736b6b290b1ac39579e398b67300d7817f4c9"
    depends_on arch: :arm64
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/depup/releases/download/v26.12.115/depup-26.12.115-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "019df904c36019d218d12f954c8fb18b143f719787734caa70566609cc248d8b"
    else
      url "https://github.com/owayo/depup/releases/download/v26.12.115/depup-26.12.115-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9f5c6125887f3edcc9c16cdcc99db6c31c81e8a541aca3ed9212b5eb2d6c4e87"
    end
  end

  def install
    bin.install "depup"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/depup --version")
  end
end
