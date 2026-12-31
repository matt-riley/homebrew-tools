class Bloodwaffle < Formula
  desc "Self-hosted coding workspace with a built-in agent"
  homepage "https://github.com/matt-riley/bloodwaffle"
  version "0.2.9"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe
    url "https://github.com/matt-riley/bloodwaffle/releases/download/v0.2.9/bloodwaffle_darwin_arm64.tar.gz"
    sha256 "b147ac75f9cbf8d2ded3ede3ad14bca4c5a605d50951526b0c2c8371cd53514f"
  end

  on_linux do
    on_intel do
      url "https://github.com/matt-riley/bloodwaffle/releases/download/v0.2.9/bloodwaffle_linux_amd64.tar.gz"
      sha256 "c23887b863bfc48fe327053f0fde6642ba013ebb3eee9b15b469cd7a780dbd9c"
    end
    on_arm do
      url "https://github.com/matt-riley/bloodwaffle/releases/download/v0.2.9/bloodwaffle_linux_arm64.tar.gz"
      sha256 "0a99551ac39c64aefe065bc54fa113000c19fa152963d7ff7e638110b33bd72b"
    end
  end

  def install
    bin.install "bloodwaffle"
  end

  test do
    system bin/"bloodwaffle", "--version"
  end
end
