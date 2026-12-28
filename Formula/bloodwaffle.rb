# frozen_string_literal: true
# Managed by CI.
class Bloodwaffle < Formula
  desc 'Self-hosted coding workspace with a built-in agent'
  homepage 'https://github.com/matt-riley/bloodwaffle'
  version '0.1.5'
  license 'MIT'
  on_macos do
    on_intel do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.5/bloodwaffle_darwin_amd64.tar.gz'
      sha256 '8e6b6a7a8d2ad32cd4690f0094c776276cca9819af88e734565c0a9444659367'
    end
    on_arm do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.5/bloodwaffle_darwin_arm64.tar.gz'
      sha256 '529bdaf882a2c8a3a7dbb963999d40a455d3254526d2e951edc4fab7c5c4de64'
    end
  end
  on_linux do
    on_intel do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.5/bloodwaffle_linux_amd64.tar.gz'
      sha256 '04cc15b4e07efa4a0114993a8774f33573084362a0d0c8210e27607e80ba3699'
    end
    on_arm do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.5/bloodwaffle_linux_arm64.tar.gz'
      sha256 '04b89bc0163eaa2763d4f462a3bb3ad0491c311b16d10576052cad12bc096c8e'
    end
  end
  def install
    bin.install 'bloodwaffle'
  end
  test do
    system bin/'bloodwaffle', '--version'
  end
end
