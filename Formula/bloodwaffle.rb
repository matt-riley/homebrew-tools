class Bloodwaffle < Formula
  desc "Self-hosted coding workspace with a built-in agent"
  homepage "https://github.com/matt-riley/bloodwaffle"
  version "0.2.4"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe
    url "https://github.com/matt-riley/bloodwaffle/releases/download/v0.2.4/bloodwaffle_darwin_arm64.tar.gz"
    sha256 "f95ba86e865d9c8248dc9f19500c4a9f7acb105d938d37687c39cdb300fce139"
  end

  on_linux do
    on_intel do
      url "https://github.com/matt-riley/bloodwaffle/releases/download/v0.2.4/bloodwaffle_linux_amd64.tar.gz"
      sha256 "e09320238fbb98d85a7f144101a77d066d695cfa2469bfd590d4be3a3d61caf5"
    end
    on_arm do
      url "https://github.com/matt-riley/bloodwaffle/releases/download/v0.2.4/bloodwaffle_linux_arm64.tar.gz"
      sha256 "77c50691dcd0a8582a91bebf13325ef7e67ae08e575801e96c6a73f3a4984449"
    end
  end

  def install
    bin.install "bloodwaffle"
  end

  test do
    system bin/"bloodwaffle", "--version"
  end
end
