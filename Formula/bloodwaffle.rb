class Bloodwaffle < Formula
  desc "Self-hosted coding workspace with a built-in agent"
  homepage "https://github.com/matt-riley/bloodwaffle"
  version "0.2.6"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe
    url "https://github.com/matt-riley/bloodwaffle/releases/download/v0.2.6/bloodwaffle_darwin_arm64.tar.gz"
    sha256 "e527ecc7f7c2f4888d5b1ffffc7202b3e0837f0090be8f8d139562fac3acfbf1"
  end

  on_linux do
    on_intel do
      url "https://github.com/matt-riley/bloodwaffle/releases/download/v0.2.6/bloodwaffle_linux_amd64.tar.gz"
      sha256 "2d94720d4eac1754bd2ba655a737f8c3e61511d2b53f0991baca88cd73160f28"
    end
    on_arm do
      url "https://github.com/matt-riley/bloodwaffle/releases/download/v0.2.6/bloodwaffle_linux_arm64.tar.gz"
      sha256 "12c4d75ad7f35908e48f13d8704890773e853e400f09152780340206985bcc97"
    end
  end

  def install
    bin.install "bloodwaffle"
  end

  test do
    system bin/"bloodwaffle", "--version"
  end
end
