class Dbf < Formula
  desc "Configuration tool for Debian hosts"
  homepage "https://github.com/mofelee/debianform"
  version "0.9.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mofelee/debianform/releases/download/v0.9.0/dbf_v0.9.0_darwin_arm64.tar.gz"
      sha256 "0a211d9e4c582364554aa84c044673b69d2db5cddcbe88da18bb18178e347efb"
    else
      url "https://github.com/mofelee/debianform/releases/download/v0.9.0/dbf_v0.9.0_darwin_amd64.tar.gz"
      sha256 "136b9123a137a2f7df10d523aeaec86937efa843a45afd4914e4a02b50651fb4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mofelee/debianform/releases/download/v0.9.0/dbf_v0.9.0_linux_arm64.tar.gz"
      sha256 "51f660d2ea273bc33544afe91574504d78c1d6fbfe5a5f707e4d870200b27bb1"
    else
      url "https://github.com/mofelee/debianform/releases/download/v0.9.0/dbf_v0.9.0_linux_amd64.tar.gz"
      sha256 "ed7655d6c5e04f1db92d8ab26d85fc9f7d5b74c10d157fbf43b5525677ed98b5"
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
