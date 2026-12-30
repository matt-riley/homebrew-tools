class Bloodwaffle < Formula
  desc "Self-hosted coding workspace with a built-in agent"
  homepage "https://github.com/matt-riley/bloodwaffle"
  version "0.2.2"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe
    url "https://github.com/matt-riley/bloodwaffle/releases/download/v0.2.2/bloodwaffle_darwin_arm64.tar.gz"
    sha256 "f914134829aa380a0878afaa13bb1450e1b32e071289945b335fdd9247828277"
  end

  on_linux do
    on_intel do
      url "https://github.com/matt-riley/bloodwaffle/releases/download/v0.2.2/bloodwaffle_linux_amd64.tar.gz"
      sha256 "9336456d24be2c6897b1ce14ed32f30115079a5d1680b3571ddcee6b93f15466"
    end
    on_arm do
      url "https://github.com/matt-riley/bloodwaffle/releases/download/v0.2.2/bloodwaffle_linux_arm64.tar.gz"
      sha256 "507e5d0e581c79831ec8997a7a1fbef31f762d726217b7e549d820f01d7eadd5"
    end
  end

  def install
    bin.install "bloodwaffle"
  end

  test do
    system bin/"bloodwaffle", "--version"
  end
end
