class Bloodwaffle < Formula
  desc "Self-hosted coding workspace with a built-in agent"
  homepage "https://github.com/matt-riley/bloodwaffle"
  version "0.2.8"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe
    url "https://github.com/matt-riley/bloodwaffle/releases/download/v0.2.8/bloodwaffle_darwin_arm64.tar.gz"
    sha256 "ebb7dfe1d0782f87df8f2b5468d82fbcd8e1bf702000fa3f85eed5a69ca14fb2"
  end

  on_linux do
    on_intel do
      url "https://github.com/matt-riley/bloodwaffle/releases/download/v0.2.8/bloodwaffle_linux_amd64.tar.gz"
      sha256 "77f7bb919de4ff94af431885eb4cf6d49b21fce481d8b8a061518df1226c3a99"
    end
    on_arm do
      url "https://github.com/matt-riley/bloodwaffle/releases/download/v0.2.8/bloodwaffle_linux_arm64.tar.gz"
      sha256 "1e5ea5febdba3797500ae55e547b001fabe88f35412c687396857bf028827431"
    end
  end

  def install
    bin.install "bloodwaffle"
  end

  test do
    system bin/"bloodwaffle", "--version"
  end
end
