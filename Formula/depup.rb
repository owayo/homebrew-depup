class Depup < Formula
  desc "Multi-language dependency updater CLI tool"
  homepage "https://github.com/owayo/depup"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/depup/releases/download/v26.12.102/depup-aarch64-apple-darwin.tar.gz"
      sha256 "4d2fe1b5868d2616c4523c161524501b464137d967f92ecc6c708498770e9de0"
    else
      url "https://github.com/owayo/depup/releases/download/v26.12.102/depup-x86_64-apple-darwin.tar.gz"
      sha256 "d4e630467e26712136461292ccc89de21a5c34131ca117af2da6c54f6a72a79d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/depup/releases/download/v26.12.102/depup-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "43912f1e26377f32ad416ba762c9bbfbc7c512654a3ce2532b9ad31f36a9f721"
    else
      url "https://github.com/owayo/depup/releases/download/v26.12.102/depup-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "14f53b9246414c354b4250fca5d88f133dc5ab3ab2303c5b7654637609f4900c"
    end
  end

  def install
    bin.install "depup"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/depup --version")
  end
end
