class Depup < Formula
  desc "Multi-language dependency updater CLI tool"
  homepage "https://github.com/owayo/depup"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/depup/releases/download/v26.11.105/depup-aarch64-apple-darwin.tar.gz"
      sha256 "77a3d5621a34a1b7fd63a900faa4839fe13c341ddae7b5d8e83a82f4d975cb86"
    else
      url "https://github.com/owayo/depup/releases/download/v26.11.105/depup-x86_64-apple-darwin.tar.gz"
      sha256 "fb8674d91bacfb08821ded99d8e6ea462ae05836977fda79f37ff07e793b3799"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/depup/releases/download/v26.11.105/depup-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bf22ef10006f4933857197e7a81ec9d0a84fa32bfdbbe4fb9c050659fed02d99"
    else
      url "https://github.com/owayo/depup/releases/download/v26.11.105/depup-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dc98508526c04ed116d41719cb647b56e61015ff63079cfae44a306a6cf411ba"
    end
  end

  def install
    bin.install "depup"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/depup --version")
  end
end
