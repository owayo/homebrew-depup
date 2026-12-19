class Depup < Formula
  desc "Multi-language dependency updater CLI tool"
  homepage "https://github.com/owayo/depup"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/depup/releases/download/v26.12.110/depup-aarch64-apple-darwin.tar.gz"
      sha256 "a8de9354543bb0fc8f7730c5eabd8bcff9ad9f16b8cab1e926a83987023d7ed3"
    else
      url "https://github.com/owayo/depup/releases/download/v26.12.110/depup-x86_64-apple-darwin.tar.gz"
      sha256 "a2b09a87d236c9dca3f5800bd507fff4096a375d5bef5c73fef574342cb6706c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/depup/releases/download/v26.12.110/depup-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d460d6ca62339b84506adbde7658b3aa7bc26678fbd76e3ddc8555eec7567b0f"
    else
      url "https://github.com/owayo/depup/releases/download/v26.12.110/depup-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dbac1411f71df862d42c568f27855382c5fe18f4aa17f1903a42c1b98031c397"
    end
  end

  def install
    bin.install "depup"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/depup --version")
  end
end
