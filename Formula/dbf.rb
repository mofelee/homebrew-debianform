class Dbf < Formula
  desc "Configuration tool for Debian hosts"
  homepage "https://github.com/mofelee/debianform"
  version "0.10.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mofelee/debianform/releases/download/v0.10.0/dbf_v0.10.0_darwin_arm64.tar.gz"
      sha256 "27835c3a84f375a9e31e7fc2be4e312c9cc14c8bd6c1fa25d927d6d538ca2d17"
    else
      url "https://github.com/mofelee/debianform/releases/download/v0.10.0/dbf_v0.10.0_darwin_amd64.tar.gz"
      sha256 "6c48f8bfba163cb9e8ac53bf7806f197f02617b17f16d1455c91c651adc46d21"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mofelee/debianform/releases/download/v0.10.0/dbf_v0.10.0_linux_arm64.tar.gz"
      sha256 "a556322f223cd457bc4fb4c88ee13fad285b8afdeffa71e0a73e4da4e3620b24"
    else
      url "https://github.com/mofelee/debianform/releases/download/v0.10.0/dbf_v0.10.0_linux_amd64.tar.gz"
      sha256 "890b14d84c0126d746f0385891774f9fac83b9c2256f5c561157bc3ae6ff9f9c"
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
