# frozen_string_literal: true
# Managed by CI.
class Panda < Formula
  desc 'Modular Rust coding harness with a native macOS sandbox'
  homepage 'https://github.com/matt-riley/panda'
  version '0.1.29'
  on_macos do
    on_intel do
      url 'https://github.com/matt-riley/panda/releases/download/v0.1.29/panda_darwin_amd64.tar.gz'
      sha256 '1a71361de22cb18552c3abd6bd205284fc13b59513d69047091db8d0332cb371'
    end
    on_arm do
      url 'https://github.com/matt-riley/panda/releases/download/v0.1.29/panda_darwin_arm64.tar.gz'
      sha256 '3956e8fb42be6500efe7134e55190d1b8a6e219a5121eb9dddb11524c4e4e268'
    end
  end
  def install
    bin.install 'panda'
  end
  test do
    system bin/'panda', '--version'
  end
end
