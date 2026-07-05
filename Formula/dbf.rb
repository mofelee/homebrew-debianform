class Dbf < Formula
  desc "Configuration tool for Debian hosts"
  homepage "https://github.com/mofelee/debianform"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mofelee/debianform/releases/download/v0.3.0/dbf_v0.3.0_darwin_arm64.tar.gz"
      sha256 "0731a6bc169bab2ac0a7197cc1483cad6c54188b925147a9fb20db90f7672cd6"
    else
      url "https://github.com/mofelee/debianform/releases/download/v0.3.0/dbf_v0.3.0_darwin_amd64.tar.gz"
      sha256 "3cfb4c594c9de6b357698ee31f95c47b89b00d4ad083e9f6468be7123d23a1a0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mofelee/debianform/releases/download/v0.3.0/dbf_v0.3.0_linux_arm64.tar.gz"
      sha256 "79a4cf18d9e511149ab218f9ec2ea8b80f63b8c42277546ccae43e9cf11f6f43"
    else
      url "https://github.com/mofelee/debianform/releases/download/v0.3.0/dbf_v0.3.0_linux_amd64.tar.gz"
      sha256 "3f2b170014fe753807b6632cceceb7e6463c98f15fcb52e9e8be1ac11db1d14e"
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
