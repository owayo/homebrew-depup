class Depup < Formula
  desc "Multi-language dependency updater CLI tool"
  homepage "https://github.com/owayo/depup"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/depup/releases/download/v26.12.103/depup-aarch64-apple-darwin.tar.gz"
      sha256 "b3d1920c5a0fa1795edf69e7a61025acbf729b6bf12bdc51a92b08a88791394e"
    else
      url "https://github.com/owayo/depup/releases/download/v26.12.103/depup-x86_64-apple-darwin.tar.gz"
      sha256 "fa85df2a393db9b0d4e9968ba12da9c22071883617b6b2e4e5c3d75ce81069ae"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/depup/releases/download/v26.12.103/depup-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "75abcea7387aaabe74bf842cbfc329bc9bffae32506cef55316953f6071d5c25"
    else
      url "https://github.com/owayo/depup/releases/download/v26.12.103/depup-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c905151d74263e11998e5f4e2ed4d6e2a379d1875f6d6e3bc1232af7fba4d825"
    end
  end

  def install
    bin.install "depup"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/depup --version")
  end
end
