class Dbf < Formula
  desc "Configuration tool for Debian hosts"
  homepage "https://github.com/mofelee/debianform"
  version "0.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mofelee/debianform/releases/download/v0.6.0/dbf_v0.6.0_darwin_arm64.tar.gz"
      sha256 "2216a941217cb03146822cdf265f1bab8b667a4dc49f09c78479d806ba327547"
    else
      url "https://github.com/mofelee/debianform/releases/download/v0.6.0/dbf_v0.6.0_darwin_amd64.tar.gz"
      sha256 "1ecfdca3df55f4bc925a8d5090f8384c72ae5895196409f678fecbb22dc7e7e0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mofelee/debianform/releases/download/v0.6.0/dbf_v0.6.0_linux_arm64.tar.gz"
      sha256 "19d772b0c6b6dc85366f49f8aea411b03cc99ff2c1b402a230ae2013e4fbbe00"
    else
      url "https://github.com/mofelee/debianform/releases/download/v0.6.0/dbf_v0.6.0_linux_amd64.tar.gz"
      sha256 "f1d60311436b993753aa27b96b4de6600b0e7c967e518c28a027136573816240"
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
