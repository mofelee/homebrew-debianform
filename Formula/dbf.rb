class Dbf < Formula
  desc "Configuration tool for Debian hosts"
  homepage "https://github.com/mofelee/debianform"
  version "0.11.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mofelee/debianform/releases/download/v0.11.0/dbf_v0.11.0_darwin_arm64.tar.gz"
      sha256 "fbcb31f57a8795d976a3a3604a9678d99faa0faba64b43da6842a7d4621fb999"
    else
      url "https://github.com/mofelee/debianform/releases/download/v0.11.0/dbf_v0.11.0_darwin_amd64.tar.gz"
      sha256 "814d4a909b27cefe921670386b1b5c08a3e1a122ec4b069cb64e1d92277197f2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mofelee/debianform/releases/download/v0.11.0/dbf_v0.11.0_linux_arm64.tar.gz"
      sha256 "df844f902e930890316873766aebb18f793173f4d08135fe25088b269beff217"
    else
      url "https://github.com/mofelee/debianform/releases/download/v0.11.0/dbf_v0.11.0_linux_amd64.tar.gz"
      sha256 "224c9028bc5e5f3baa390745f5be1883291856f328b689fdf4e9f9d15c4c74ac"
    end
  end

  def install
    bin.install "dbf"
    pkgshare.install "README.md", "README.zh-CN.md", "CHANGELOG.md", "CHANGELOG.zh-CN.md", "SECURITY.md", "SECURITY.zh-CN.md", "docs", "examples"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dbf version")
  end
end
