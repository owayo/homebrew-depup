class Depup < Formula
  desc "Multi-language dependency updater CLI tool"
  homepage "https://github.com/owayo/depup"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/depup/releases/download/v26.12.107/depup-aarch64-apple-darwin.tar.gz"
      sha256 "34f1742ec044a1bfd02f8d60ee83d1160a089f3e64b5fde4735d769e892c64de"
    else
      url "https://github.com/owayo/depup/releases/download/v26.12.107/depup-x86_64-apple-darwin.tar.gz"
      sha256 "4c77f0e2f120dfa2ac403dbd7919c99f04b170bfb2c5ba3c109f85af535a4d54"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/depup/releases/download/v26.12.107/depup-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "76269fda2e513f58bdeebbb5f51ae920705be2d8b5c559a0d4af84576d27fa95"
    else
      url "https://github.com/owayo/depup/releases/download/v26.12.107/depup-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0ac8dc0d519abb82afb6bddafce869586c65687550d31fd755dcdae9d4d76e85"
    end
  end

  def install
    bin.install "depup"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/depup --version")
  end
end
