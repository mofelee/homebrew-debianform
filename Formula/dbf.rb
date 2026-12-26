class Dbf < Formula
  desc "Configuration tool for Debian hosts"
  homepage "https://github.com/mofelee/debianform"
  version "0.13.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mofelee/debianform/releases/download/v0.13.0/dbf_v0.13.0_darwin_arm64.tar.gz"
      sha256 "225c6287f64b0ab3dba26c2f0cdd821335590d59d5a9c84f7e532df8dcb68bc7"
    else
      url "https://github.com/mofelee/debianform/releases/download/v0.13.0/dbf_v0.13.0_darwin_amd64.tar.gz"
      sha256 "903ac047d8443aa94c0ad94aadbda14a717636227785fbee8bf6ad9a2191fdb5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mofelee/debianform/releases/download/v0.13.0/dbf_v0.13.0_linux_arm64.tar.gz"
      sha256 "bc19426d7a53c9ddd4f3abaa2768956acfe786863266152d26c6afd34acd0ce0"
    else
      url "https://github.com/mofelee/debianform/releases/download/v0.13.0/dbf_v0.13.0_linux_amd64.tar.gz"
      sha256 "adb467d2a893da97dc3591c27ab75d75366360067b3b842a761ea6b0fe943478"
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
