class Bloodwaffle < Formula
  desc "Self-hosted coding workspace with a built-in agent"
  homepage "https://github.com/matt-riley/bloodwaffle"
  version "0.2.5"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe
    url "https://github.com/matt-riley/bloodwaffle/releases/download/v0.2.5/bloodwaffle_darwin_arm64.tar.gz"
    sha256 "0f59ac56d8585f1052198df2714661ee5f4d22e923ace6ab919d3c32a0d66bf3"
  end

  on_linux do
    on_intel do
      url "https://github.com/matt-riley/bloodwaffle/releases/download/v0.2.5/bloodwaffle_linux_amd64.tar.gz"
      sha256 "e0389e8611c49d4c65eb848bb6e68da310c5b3b5ec5142e89705bbf67356e806"
    end
    on_arm do
      url "https://github.com/matt-riley/bloodwaffle/releases/download/v0.2.5/bloodwaffle_linux_arm64.tar.gz"
      sha256 "56057d6db3ee74b9ba940cee69429c5b59f104f1080f2d811d60d73bc6e8ce5b"
    end
  end

  def install
    bin.install "bloodwaffle"
  end

  test do
    system bin/"bloodwaffle", "--version"
  end
end
