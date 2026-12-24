# frozen_string_literal: true
# Managed by CI.
class Deadwood < Formula
  desc 'Unused file and dependency analysis for TypeScript, Rust, Go and Lua'
  homepage 'https://github.com/matt-riley/deadwood'
  version '0.1.6'
  license 'MIT'
  on_macos do
    on_intel do
      url 'https://github.com/matt-riley/deadwood/releases/download/v0.1.6/deadwood_darwin_amd64.tar.gz'
      sha256 '5298c4915cc9d6cc8a48cdb8bb61cfc43f047328cd944af91afdd33adfa16450'
    end
    on_arm do
      url 'https://github.com/matt-riley/deadwood/releases/download/v0.1.6/deadwood_darwin_arm64.tar.gz'
      sha256 'b2e776c38de471b454f3a1ecc01fb607e11a1156c85fb024af85e8f8bb709a7b'
    end
  end
  on_linux do
    on_intel do
      url 'https://github.com/matt-riley/deadwood/releases/download/v0.1.6/deadwood_linux_amd64.tar.gz'
      sha256 '67c913f882e95177beff885ce170c42b306fe28caf116d8caf9081b6b615cc78'
    end
    on_arm do
      url 'https://github.com/matt-riley/deadwood/releases/download/v0.1.6/deadwood_linux_arm64.tar.gz'
      sha256 '9cbba9b39ef6d1368377e46b73dedf2e87ef796649e5c3024b5eafb15f11f737'
    end
  end
  def install
    bin.install 'deadwood'
  end
  test do
    system bin/'deadwood', '--version'
  end
end
