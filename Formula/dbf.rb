class Dbf < Formula
  desc "Configuration tool for Debian hosts"
  homepage "https://github.com/mofelee/debianform"
  version "0.12.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mofelee/debianform/releases/download/v0.12.0/dbf_v0.12.0_darwin_arm64.tar.gz"
      sha256 "b40e7c8d9e6c1a7d606e8bb12212a21c1df7e63ccd998e8a9ff21c7bd5abc011"
    else
      url "https://github.com/mofelee/debianform/releases/download/v0.12.0/dbf_v0.12.0_darwin_amd64.tar.gz"
      sha256 "5627b67483f0987dfa9b98ee1c4645106c691ccb4e2862d9074ae15de5939477"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mofelee/debianform/releases/download/v0.12.0/dbf_v0.12.0_linux_arm64.tar.gz"
      sha256 "c4cca3c2306a1a793dec1dfc7e75caac593a5af8c0fbab5dba5e08a3d3085b59"
    else
      url "https://github.com/mofelee/debianform/releases/download/v0.12.0/dbf_v0.12.0_linux_amd64.tar.gz"
      sha256 "2ae77f76ee105a376f2b1262f77934dd0f57597ff8749e5a4b6c1fddfe5f1d75"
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
