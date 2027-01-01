class Dbfly < Formula
  desc "High-performance HTAP edge-native database engine"
  homepage "https://github.com/bbhcoder/dbfly"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bbhcoder/dbfly/releases/download/v0.1.0/dbfly-darwin-aarch64.tar.gz"
      sha256 "95fa7287b8e0ca73b35c06b9e67952cd1fe631fcd41dec051d9cee19b0864d6d"
    else
      url "https://github.com/bbhcoder/dbfly/releases/download/v0.1.0/dbfly-darwin-x86_64.tar.gz"
      sha256 ""
    end
  end

  on_linux do
    url "https://github.com/bbhcoder/dbfly/releases/download/v0.1.0/dbfly-linux-x86_64.tar.gz"
    sha256 "e45b0476220a1dd1de2ac4b0e99e32f2e39c160cf92c19288d65dfdbc34df938"
  end

  def install
    bin.install "dbfly"
  end

  test do
    assert_match "dbfly", shell_output("#{bin}/dbfly --version", 1)
  end
end
