class Depup < Formula
  desc "Multi-language dependency updater CLI tool"
  homepage "https://github.com/owayo/depup"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/depup/releases/download/v26.12.105/depup-aarch64-apple-darwin.tar.gz"
      sha256 "6a19154107e19d7b6dbb26feaece869b6943f4d5c725ecde0dafdf678a7bc883"
    else
      url "https://github.com/owayo/depup/releases/download/v26.12.105/depup-x86_64-apple-darwin.tar.gz"
      sha256 "6813e9b6c2b13ed14001285a49e477d9aebcfc3d9b51d60aab9d7aeb9b530422"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/depup/releases/download/v26.12.105/depup-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "23a8d120274bf7b9f1600285e4e0a94077ca00365476d5e9f97ad364af70a26c"
    else
      url "https://github.com/owayo/depup/releases/download/v26.12.105/depup-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "23f4c8253288866006aec6004fc06e1c8f6873248a3d2533b20023f7662c78ba"
    end
  end

  def install
    bin.install "depup"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/depup --version")
  end
end
