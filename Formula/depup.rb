class Depup < Formula
  desc "Multi-language dependency updater CLI tool"
  homepage "https://github.com/owayo/depup"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/depup/releases/download/v26.12.106/depup-aarch64-apple-darwin.tar.gz"
      sha256 "f91058457f61fc5f5974e7d87280f57d8ab1f47672b6a5bc3d0361805d9b7842"
    else
      url "https://github.com/owayo/depup/releases/download/v26.12.106/depup-x86_64-apple-darwin.tar.gz"
      sha256 "51052ac68a3f648fe937366df8262916c9372543b026cc53f1bbf22f8ec8dd52"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/owayo/depup/releases/download/v26.12.106/depup-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "613489708d9ab31eb4cbc36e5c8672675025fa3528375ec8bfa80742c49d82b1"
    else
      url "https://github.com/owayo/depup/releases/download/v26.12.106/depup-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2e13b8b910bfd10daa1f22ea93dd3645aafeb4c10fac40794d6cf17fb956f597"
    end
  end

  def install
    bin.install "depup"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/depup --version")
  end
end
