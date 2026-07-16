class Dbf < Formula
  desc "Configuration tool for Debian hosts"
  homepage "https://github.com/mofelee/debianform"
  version "0.8.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mofelee/debianform/releases/download/v0.8.0/dbf_v0.8.0_darwin_arm64.tar.gz"
      sha256 "fac059a6506bca0b5e70c74eb3a967c8122417cee309750e79187bf819533489"
    else
      url "https://github.com/mofelee/debianform/releases/download/v0.8.0/dbf_v0.8.0_darwin_amd64.tar.gz"
      sha256 "9f94fd451bcaf799daa0aee23e617fd104b8241318ff0595fe44b5158be9c84b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mofelee/debianform/releases/download/v0.8.0/dbf_v0.8.0_linux_arm64.tar.gz"
      sha256 "84a8850efb406ee94de58883caafbb55834816ad833222aa8b8a600f9a997887"
    else
      url "https://github.com/mofelee/debianform/releases/download/v0.8.0/dbf_v0.8.0_linux_amd64.tar.gz"
      sha256 "9d455b00d051c519d07864f8fd68189da1e063b8c834c3d366b9c77ca837eca8"
    end
  end

  def install
    bin.install "dbf"
    pkgshare.install "README.md", "README.zh-CN.md", "docs", "examples"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dbf version")
  end
end
