class Depup < Formula
  desc "Multi-language dependency updater CLI tool"
  homepage "https://github.com/owayo/depup"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/depup/releases/download/v26.12.109/depup-aarch64-apple-darwin.tar.gz"
      sha256 "f31da4c7829e5522e8a481ddc63d9fb82b793329558bb7c70a5e13693b7737db"
    else
      url "https://github.com/owayo/depup/releases/download/v26.12.109/depup-x86_64-apple-darwin.tar.gz"
      sha256 "c26464ec315fcfc65e1b4d4fa02d7aca7e349a550667c20fb21627582500efc0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/depup/releases/download/v26.12.109/depup-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a8b31ad6c0bbef7ed69b356dd8a7869b83558d7fa833ee3ac2c803da0ead52b4"
    else
      url "https://github.com/owayo/depup/releases/download/v26.12.109/depup-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ddd2c8e476d762f7d50f5813588cfb896c3407e1427bcb9b33a104328b37ba51"
    end
  end

  def install
    bin.install "depup"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/depup --version")
  end
end
