class Dbf < Formula
  desc "Configuration tool for Debian hosts"
  homepage "https://github.com/mofelee/debianform"
  version "0.7.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mofelee/debianform/releases/download/v0.7.0/dbf_v0.7.0_darwin_arm64.tar.gz"
      sha256 "637c52dc52763768fd0d73b3102ce0bdaaff252684f376434058a19f0402a03c"
    else
      url "https://github.com/mofelee/debianform/releases/download/v0.7.0/dbf_v0.7.0_darwin_amd64.tar.gz"
      sha256 "9161cf2c85699651ae5876f4ff1b5311f41a064aac1c75aab809914ea7e65948"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mofelee/debianform/releases/download/v0.7.0/dbf_v0.7.0_linux_arm64.tar.gz"
      sha256 "c4e290a670eb0e36adfde1a6ca73ad12c6431e9e07c8379251ee2ce2c58d4882"
    else
      url "https://github.com/mofelee/debianform/releases/download/v0.7.0/dbf_v0.7.0_linux_amd64.tar.gz"
      sha256 "30157b2995d6830c6983ab934f5c98683b3f6fa595d5c099622ab725438b5cec"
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
