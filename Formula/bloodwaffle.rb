# frozen_string_literal: true
# Managed by CI.
class Bloodwaffle < Formula
  desc 'Self-hosted coding workspace with a built-in agent'
  homepage 'https://github.com/matt-riley/bloodwaffle'
  version '0.1.9'
  license 'MIT'
  on_macos do
    on_intel do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.9/bloodwaffle_darwin_amd64.tar.gz'
      sha256 '96913bc77f41fb08a14657524cfd33339fa984c59d6e3ae19774194745fe69e4'
    end
    on_arm do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.9/bloodwaffle_darwin_arm64.tar.gz'
      sha256 '3e9ce46a27035d6393c1c59f98988ba3a3d877d9a4a0179dc7073e255c58b9b3'
    end
  end
  on_linux do
    on_intel do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.9/bloodwaffle_linux_amd64.tar.gz'
      sha256 '759dddc952aac2085b36edf3a82911a5c32d490269038b0956ec8c2484920f62'
    end
    on_arm do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.9/bloodwaffle_linux_arm64.tar.gz'
      sha256 '89b0e5b518b18aadc47d0f2482a24c5fe3b8b6976b477639ed2ba030dda945af'
    end
  end
  def install
    bin.install 'bloodwaffle'
  end
  test do
    system bin/'bloodwaffle', '--version'
  end
end
