class Bloodwaffle < Formula
  desc "Self-hosted coding workspace with a built-in agent"
  homepage "https://github.com/matt-riley/bloodwaffle"
  version "0.2.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe
    url "https://github.com/matt-riley/bloodwaffle/releases/download/v0.2.0/bloodwaffle_darwin_arm64.tar.gz"
    sha256 "3bc280cd17deb34847c246aa714130fd7aa35de641ffddddaba3b5d0f27e4bbd"
  end

  on_linux do
    on_intel do
      url "https://github.com/matt-riley/bloodwaffle/releases/download/v0.2.0/bloodwaffle_linux_amd64.tar.gz"
      sha256 "c6045bb652d37fe8a062ead6b11e39e1d35a251b4da3df6317da2170abe6375d"
    end
    on_arm do
      url "https://github.com/matt-riley/bloodwaffle/releases/download/v0.2.0/bloodwaffle_linux_arm64.tar.gz"
      sha256 "bf722c4f4dcfff4db4d0a7c65b537d5329d4876f2ed274cf6c72f0d5d050f638"
    end
  end

  def install
    bin.install "bloodwaffle"
  end

  test do
    system bin/"bloodwaffle", "--version"
  end
end
