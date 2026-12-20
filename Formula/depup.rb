class Depup < Formula
  desc "Multi-language dependency updater CLI tool"
  homepage "https://github.com/owayo/depup"
  license "MIT"

  on_macos do
    url "https://github.com/owayo/depup/releases/download/v26.12.112/depup-26.12.112-aarch64-apple-darwin.tar.gz"
    sha256 "152846af8e8073f3492bf710f61696260f53caedea2ee2683b9f1330981c3b1f"
    depends_on arch: :arm64
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/depup/releases/download/v26.12.112/depup-26.12.112-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3f7bc16b0c8b9db16d28bad68abb7c5c710a2bb8d989cb3103e868e67cd3b93b"
    else
      url "https://github.com/owayo/depup/releases/download/v26.12.112/depup-26.12.112-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "215e87a6368b01ea4eec0392f7f56e69f05171ce0b50c6f562d366569971b792"
    end
  end

  def install
    bin.install "depup"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/depup --version")
  end
end
