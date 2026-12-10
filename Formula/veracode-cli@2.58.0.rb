class VeracodeCliAT2580 < Formula
  desc "Command-line tool for testing application security with Veracode"
  homepage "https://www.veracode.com"
  version "2.58.0"
  license "MIT"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://tools.veracode.com/veracode-cli/veracode-cli_2.58.0_macosx_arm64.tar.gz"
      sha256 "413468bf3a0a6531e2635202067fa214b1055d7fa87924fe598fa10b66d3ddb0"
    elsif Hardware::CPU.intel?
      url "https://tools.veracode.com/veracode-cli/veracode-cli_2.58.0_macosx_x86.tar.gz"
      sha256 "2be9253b967a8137ed09af50ac4e2eb5e0d3d6f82f7f1f0762a92e92f5f5a7df"
    end
  elsif OS.linux?
    url "https://tools.veracode.com/veracode-cli/veracode-cli_2.58.0_linux_x86.tar.gz"
    sha256 "477e8fd169efcf31bc7ef0f9cb6731943bdcc2fc82afe323e7591ca1e9286d0b"
  end
  def install
    bin.install "veracode"
  end
  test do
    system "#{bin}/veracode", "version"
  end
end
