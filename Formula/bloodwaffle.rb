class Bloodwaffle < Formula
  desc "Self-hosted coding workspace with a built-in agent"
  homepage "https://github.com/matt-riley/bloodwaffle"
  version "0.2.7"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe
    url "https://github.com/matt-riley/bloodwaffle/releases/download/v0.2.7/bloodwaffle_darwin_arm64.tar.gz"
    sha256 "f065f6e8794fd03720eac52e2b77dc75fe9b67fd2d680e5c06119f2d3bb06840"
  end

  on_linux do
    on_intel do
      url "https://github.com/matt-riley/bloodwaffle/releases/download/v0.2.7/bloodwaffle_linux_amd64.tar.gz"
      sha256 "af2a709149541d285d9a78e186c689c13b6b0144e62f438ffdeb52f1fbada8bb"
    end
    on_arm do
      url "https://github.com/matt-riley/bloodwaffle/releases/download/v0.2.7/bloodwaffle_linux_arm64.tar.gz"
      sha256 "cefd8921ff9edf9854cc65ef6cb38b6e58b59026528a15d9fc348523e3c115a7"
    end
  end

  def install
    bin.install "bloodwaffle"
  end

  test do
    system bin/"bloodwaffle", "--version"
  end
end
