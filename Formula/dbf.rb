class Dbf < Formula
  desc "Configuration tool for Debian hosts"
  homepage "https://github.com/mofelee/debianform"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mofelee/debianform/releases/download/v0.4.0/dbf_v0.4.0_darwin_arm64.tar.gz"
      sha256 "cdc7bd7fdd45b312b54d253c85b86ceedefa806fd27fb518a90bdc92250264a1"
    else
      url "https://github.com/mofelee/debianform/releases/download/v0.4.0/dbf_v0.4.0_darwin_amd64.tar.gz"
      sha256 "88d8b8c7cc62e19c89be4a3f0d3068d7c0892071bb94bc9ec904c10fd421c9c0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mofelee/debianform/releases/download/v0.4.0/dbf_v0.4.0_linux_arm64.tar.gz"
      sha256 "a83f3a9bd084989689f6b5829f0b35e781c10a7362b26158aa44b3a9a07953ce"
    else
      url "https://github.com/mofelee/debianform/releases/download/v0.4.0/dbf_v0.4.0_linux_amd64.tar.gz"
      sha256 "9a4fa69c94d1a2a2f61011bb558ee8ab441a500c37939ce8d4ca852ba5f84f0e"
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
