# frozen_string_literal: true
# Managed by CI.
class Panda < Formula
  desc 'Modular Rust coding harness with a native macOS sandbox'
  homepage 'https://github.com/matt-riley/panda'
  version '0.1.30'
  on_macos do
    on_intel do
      url 'https://github.com/matt-riley/panda/releases/download/v0.1.30/panda_darwin_amd64.tar.gz'
      sha256 '1de9ff1256648be9f3e51e066ee310ce0ed3291062795aceaefbdc82a8af2a88'
    end
    on_arm do
      url 'https://github.com/matt-riley/panda/releases/download/v0.1.30/panda_darwin_arm64.tar.gz'
      sha256 '52ce2c12a0ae504935c8325b2986644c46d352e0d88932fc790e1bde4822cd93'
    end
  end
  def install
    bin.install 'panda'
  end
  test do
    system bin/'panda', '--version'
  end
end
