class Dbf < Formula
  desc "Configuration tool for Debian hosts"
  homepage "https://github.com/mofelee/debianform"
  version "0.8.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mofelee/debianform/releases/download/v0.8.1/dbf_v0.8.1_darwin_arm64.tar.gz"
      sha256 "21af89818d4b2d13fb962d4bf1defe462a1c729d97a4c8385958de64bf8cf31e"
    else
      url "https://github.com/mofelee/debianform/releases/download/v0.8.1/dbf_v0.8.1_darwin_amd64.tar.gz"
      sha256 "8c74be580a0b55eb90b92e464592ca830ee1e31a74f4fb0250589b56035ace96"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mofelee/debianform/releases/download/v0.8.1/dbf_v0.8.1_linux_arm64.tar.gz"
      sha256 "2f56de97e5a9469fe96a9d10356b9bce326fbe4cbe1ec1778e27a3d9ad2686f8"
    else
      url "https://github.com/mofelee/debianform/releases/download/v0.8.1/dbf_v0.8.1_linux_amd64.tar.gz"
      sha256 "c703b8dcaae82f792b52e749629fcc8d4e3095af00bf124e6ea36f7a8dced976"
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
