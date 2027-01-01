class Dbfly < Formula
  desc "High-performance HTAP edge-native database engine"
  homepage "https://github.com/bbhcoder/dbfly"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bbhcoder/dbfly/releases/download/v0.1.0/dbfly-darwin-aarch64.tar.gz"
      sha256 "REPLACE_WITH_MACOS_ARM64_SHA256"
    else
      url "https://github.com/bbhcoder/dbfly/releases/download/v0.1.0/dbfly-darwin-x86_64.tar.gz"
      sha256 "REPLACE_WITH_MACOS_X64_SHA256"
    end
  end

  on_linux do
    url "https://github.com/bbhcoder/dbfly/releases/download/v0.1.0/dbfly-linux-x86_64.tar.gz"
    sha256 "REPLACE_WITH_LINUX_X64_SHA256"
  end

  def install
    bin.install "dbfly"
  end

  test do
    assert_match "dbfly", shell_output("#{bin}/dbfly --version", 1)
  end
end
