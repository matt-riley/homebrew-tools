# frozen_string_literal: true
# Managed by CI.
class Crap < Formula
  desc 'Change Risk Anti-Patterns (CRAP) scoring for TypeScript, Rust, Go and Lua'
  homepage 'https://github.com/matt-riley/crap'
  version '0.1.8'
  license 'MIT'
  on_macos do
    on_intel do
      url 'https://github.com/matt-riley/crap/releases/download/v0.1.8/crap_darwin_amd64.tar.gz'
      sha256 '35f73eb3770d83e430273ba94b4b0bfeef546ec1af73422fe3681108f3ea9ac2'
    end
    on_arm do
      url 'https://github.com/matt-riley/crap/releases/download/v0.1.8/crap_darwin_arm64.tar.gz'
      sha256 '97601d613dee7963c9226a65a72d299c74159fd8946ede4ae80ec331c2ddc46b'
    end
  end
  on_linux do
    on_intel do
      url 'https://github.com/matt-riley/crap/releases/download/v0.1.8/crap_linux_amd64.tar.gz'
      sha256 'f6ac8852e74aa1c2be24a1ea5ec53d28812c64f5cf2f929c6a4c9e52a4b27047'
    end
    on_arm do
      url 'https://github.com/matt-riley/crap/releases/download/v0.1.8/crap_linux_arm64.tar.gz'
      sha256 '9589c938f6342f5748cd5ac342fed53c5996328bec5957cb9096fcf4e1d683ac'
    end
  end
  def install
    bin.install 'crap'
  end
  test do
    system bin/'crap', '--version'
  end
end
