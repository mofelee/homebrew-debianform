class Dbf < Formula
  desc "Configuration tool for Debian hosts"
  homepage "https://github.com/mofelee/debianform"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mofelee/debianform/releases/download/v0.5.0/dbf_v0.5.0_darwin_arm64.tar.gz"
      sha256 "6adfd439e69caa5e860e16d141874fc9f54715b1c5b167b3714a382abe23e764"
    else
      url "https://github.com/mofelee/debianform/releases/download/v0.5.0/dbf_v0.5.0_darwin_amd64.tar.gz"
      sha256 "3bbfc847dc7d088bcc27ffda6ade5c1fb8f7439c1fa84f67dee6a78b0db18eb8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mofelee/debianform/releases/download/v0.5.0/dbf_v0.5.0_linux_arm64.tar.gz"
      sha256 "e7bf0bfc269949e85190ef78d6798bd03198010d5e5788fd3b4e6d637e5104a5"
    else
      url "https://github.com/mofelee/debianform/releases/download/v0.5.0/dbf_v0.5.0_linux_amd64.tar.gz"
      sha256 "56fb567bfe449aa869e033b784f864ff30b77856afc7afd99472e991fa992dd2"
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
