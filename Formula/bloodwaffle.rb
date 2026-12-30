class Bloodwaffle < Formula
  desc "Self-hosted coding workspace with a built-in agent"
  homepage "https://github.com/matt-riley/bloodwaffle"
  version "0.2.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe
    url "https://github.com/matt-riley/bloodwaffle/releases/download/v0.2.1/bloodwaffle_darwin_arm64.tar.gz"
    sha256 "e250a8ba6d12a98459594d0f4b6daad35acbe7430aad3901b9e69b39c55aa6bf"
  end

  on_linux do
    on_intel do
      url "https://github.com/matt-riley/bloodwaffle/releases/download/v0.2.1/bloodwaffle_linux_amd64.tar.gz"
      sha256 "b1b0a8df048ae893af631572871f728bc117a0ae3a946c953ce636ade061e21f"
    end
    on_arm do
      url "https://github.com/matt-riley/bloodwaffle/releases/download/v0.2.1/bloodwaffle_linux_arm64.tar.gz"
      sha256 "37d6d0dce73e3e4902443336b72d1df7e76f4580b626a7800dba9b5de4db5202"
    end
  end

  def install
    bin.install "bloodwaffle"
  end

  test do
    system bin/"bloodwaffle", "--version"
  end
end
