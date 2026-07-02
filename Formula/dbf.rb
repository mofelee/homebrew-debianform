class Dbf < Formula
  desc "Configuration tool for Debian hosts"
  homepage "https://github.com/mofelee/debianform"
  version "0.2.0-alpha.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mofelee/debianform/releases/download/v0.2.0-alpha.3/dbf_v0.2.0-alpha.3_darwin_arm64.tar.gz"
      sha256 "c3188be8c53aefcfac6b2542f21b6588868d253b12b30eed9c449114df0dca83"
    else
      url "https://github.com/mofelee/debianform/releases/download/v0.2.0-alpha.3/dbf_v0.2.0-alpha.3_darwin_amd64.tar.gz"
      sha256 "49b84abf585f9c2f0ec67177c0a05238ae8378b3f96f85ce010f0cd8ad4d0324"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mofelee/debianform/releases/download/v0.2.0-alpha.3/dbf_v0.2.0-alpha.3_linux_arm64.tar.gz"
      sha256 "f8328575da06e7f558cb0b13220491a40988b420eb282ff6ed80132bd0cd922c"
    else
      url "https://github.com/mofelee/debianform/releases/download/v0.2.0-alpha.3/dbf_v0.2.0-alpha.3_linux_amd64.tar.gz"
      sha256 "7205e5bb09d4d43a08e9f366cee44d62bbd3bc3f9d7d405e6650db020b79f8bc"
    end
  end

  def install
    bin.install "dbf"
    pkgshare.install "README.md", "docs", "examples"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dbf version")
  end
end
