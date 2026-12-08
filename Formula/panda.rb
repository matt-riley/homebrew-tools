# frozen_string_literal: true
# Managed by CI.
class Panda < Formula
  desc 'Modular Rust coding harness with a native macOS sandbox'
  homepage 'https://github.com/matt-riley/panda'
  version '0.1.28'
  on_macos do
    on_intel do
      url 'https://github.com/matt-riley/panda/releases/download/v0.1.28/panda_darwin_amd64.tar.gz'
      sha256 '6e64f84132c6507c8778285689be4a5a34b26545d6704d801d3f2a337c711d95'
    end
    on_arm do
      url 'https://github.com/matt-riley/panda/releases/download/v0.1.28/panda_darwin_arm64.tar.gz'
      sha256 '410031a43cc78bffbbde65d9bc0235d7480f4968e48f0897bd7b57d16db14f94'
    end
  end
  def install
    bin.install 'panda'
  end
  test do
    system bin/'panda', '--version'
  end
end
