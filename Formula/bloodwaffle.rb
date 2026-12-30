class Bloodwaffle < Formula
  desc "Self-hosted coding workspace with a built-in agent"
  homepage "https://github.com/matt-riley/bloodwaffle"
  version "0.2.3"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe
    url "https://github.com/matt-riley/bloodwaffle/releases/download/v0.2.3/bloodwaffle_darwin_arm64.tar.gz"
    sha256 "7c6cab0763568f6c8db7b6fe4641188b29b5c3b16d37e32cc8c59cc80774dfbe"
  end

  on_linux do
    on_intel do
      url "https://github.com/matt-riley/bloodwaffle/releases/download/v0.2.3/bloodwaffle_linux_amd64.tar.gz"
      sha256 "e7e241e83cd34f6c29f842ed416b5b06cea3e182aaccd931069f0a1f889adce4"
    end
    on_arm do
      url "https://github.com/matt-riley/bloodwaffle/releases/download/v0.2.3/bloodwaffle_linux_arm64.tar.gz"
      sha256 "5259a13d3f1c4be47bf32408a26f26155cd47f61a539b70b6a897ac2638746a2"
    end
  end

  def install
    bin.install "bloodwaffle"
  end

  test do
    system bin/"bloodwaffle", "--version"
  end
end
