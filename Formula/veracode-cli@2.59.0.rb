class VeracodeCliAT2590 < Formula
  desc "Command-line tool for testing application security with Veracode"
  homepage "https://www.veracode.com"
  version "2.59.0"
  license "MIT"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://tools.veracode.com/veracode-cli/veracode-cli_2.59.0_macosx_arm64.tar.gz"
      sha256 "d45dd9ac61bc7df55d940fe93769beb693faaf50b91b275649a4a4d348f9452b"
    elsif Hardware::CPU.intel?
      url "https://tools.veracode.com/veracode-cli/veracode-cli_2.59.0_macosx_x86.tar.gz"
      sha256 "42495c9fd565ab18fb9efcd013357aacdd031b45fd1f434e02aef282809bcde5"
    end
  elsif OS.linux?
    url "https://tools.veracode.com/veracode-cli/veracode-cli_2.59.0_linux_x86.tar.gz"
    sha256 "310abd5db8512f609cbc4ba6cbc753e9e5f25782bdd674f3439c9bcfd6b3c703"
  end
  def install
    bin.install "veracode"
  end
  test do
    system "#{bin}/veracode", "version"
  end
end
