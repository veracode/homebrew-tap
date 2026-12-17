class VeracodeCli < Formula
  desc "Command-line tool for testing application security with Veracode"
  homepage "https://www.veracode.com"
  version "2.60.0"
  license "MIT"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://tools.veracode.com/veracode-cli/veracode-cli_2.60.0_macosx_arm64.tar.gz"
      sha256 "e0ba7192636798ce684a08f1b5070703a791ef19cf0235a17b0b6f7fa4555fb2"
    elsif Hardware::CPU.intel?
      url "https://tools.veracode.com/veracode-cli/veracode-cli_2.60.0_macosx_x86.tar.gz"
      sha256 "927d4c198940c25afac1591730b2684e067b62076921eab23bb27f0b78c43bd1"
    end
  elsif OS.linux?
    url "https://tools.veracode.com/veracode-cli/veracode-cli_2.60.0_linux_x86.tar.gz"
    sha256 "bb2866abfe168d954b4a2a68dc0b0df838ea39ea38294416c506392d71ae826c"
  end
  def install
    bin.install "veracode"
  end
  test do
    system "#{bin}/veracode", "version"
  end
end
