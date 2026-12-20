class Depup < Formula
  desc "Multi-language dependency updater CLI tool"
  homepage "https://github.com/owayo/depup"
  license "MIT"

  on_macos do
    url "https://github.com/owayo/depup/releases/download/v26.12.111/depup-26.12.111-aarch64-apple-darwin.tar.gz"
    sha256 "f42e057acf71bcb1ed969d25cd05b42f52e7db210db7121f9fe15c5c82e0972e"
    depends_on arch: :arm64
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/depup/releases/download/v26.12.111/depup-26.12.111-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3c82d007132433f3c9c9ccb75d25ec5c368d53b5fc1035d8c48245198935abff"
    else
      url "https://github.com/owayo/depup/releases/download/v26.12.111/depup-26.12.111-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e2f65ef4fe2fe4c8548718e2c1ec776107cd0047cc43b3c7dce20ba9f09f8f94"
    end
  end

  def install
    bin.install "depup"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/depup --version")
  end
end
