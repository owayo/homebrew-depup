class Depup < Formula
  desc "Multi-language dependency updater CLI tool"
  homepage "https://github.com/owayo/depup"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/depup/releases/download/v26.11.104/depup-aarch64-apple-darwin.tar.gz"
      sha256 "cf7b87a4cad8eb13101cc80732df034ef3d86c17e291b58a4736fa7898ae1f50"
    else
      url "https://github.com/owayo/depup/releases/download/v26.11.104/depup-x86_64-apple-darwin.tar.gz"
      sha256 "a751ce036c8a47b7d3bf6d6fcdf04ab4238d729d8c6700d103d238440be5ce93"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/depup/releases/download/v26.11.104/depup-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "527fa228c80937e4ee407bc1bd02ddb07dd45be83ca21a5a4350632605821344"
    else
      url "https://github.com/owayo/depup/releases/download/v26.11.104/depup-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a440cda93643d8a9e14825c37ccdc095f69abf8e972d459ccdc566a46be3bf3a"
    end
  end

  def install
    bin.install "depup"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/depup --version")
  end
end
