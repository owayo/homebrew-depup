class Depup < Formula
  desc "Multi-language dependency updater CLI tool"
  homepage "https://github.com/owayo/depup"
  license "MIT"

  on_macos do
    url "https://github.com/owayo/depup/releases/download/v26.12.114/depup-26.12.114-aarch64-apple-darwin.tar.gz"
    sha256 "8cd95726f6544b5ac00843301be5b10f0640eb4edaa16a279ee95daa6df971cf"
    depends_on arch: :arm64
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/depup/releases/download/v26.12.114/depup-26.12.114-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "25c68441963f1166c6ba41eeaff41a537fce2d4792f29bbd1157498a0e9805a6"
    else
      url "https://github.com/owayo/depup/releases/download/v26.12.114/depup-26.12.114-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e69a1fc6cad9878255f95ff0df16250ff87aa9c2e72a7ed28168ec7791f74e73"
    end
  end

  def install
    bin.install "depup"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/depup --version")
  end
end
