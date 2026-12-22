class Depup < Formula
  desc "Multi-language dependency updater CLI tool"
  homepage "https://github.com/owayo/depup"
  license "MIT"

  on_macos do
    url "https://github.com/owayo/depup/releases/download/v26.12.113/depup-26.12.113-aarch64-apple-darwin.tar.gz"
    sha256 "1875a6e4f379a806a817f1415c5a04c095495bb0bfde055956d987559b3a55dc"
    depends_on arch: :arm64
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/depup/releases/download/v26.12.113/depup-26.12.113-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f65f37b3a2113fce64fed616e1b75967989c0bfb9141900487e48b3b81bd45ac"
    else
      url "https://github.com/owayo/depup/releases/download/v26.12.113/depup-26.12.113-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bd4c873195219d6b8669eeb683de4c3811e80ea2e22d9fea11c12447d28d4214"
    end
  end

  def install
    bin.install "depup"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/depup --version")
  end
end
