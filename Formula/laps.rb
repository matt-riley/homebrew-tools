# frozen_string_literal: true
# Managed by CI.
class Laps < Formula
  desc 'Profile Pi coding sessions and replay read-only thresholds'
  homepage 'https://github.com/matt-riley/laps'
  version '0.1.0'
  license 'GPL-3.0-only'
  on_macos do
    on_intel do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.0/laps_darwin_amd64.tar.gz'
      sha256 '7725ca01a91aabbbc7c8e62446a63715e7cb19d4363f56404d05fa88918f15f3'
    end
    on_arm do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.0/laps_darwin_arm64.tar.gz'
      sha256 'd2cdf4b7129e72afa78ad94ee82bb75be91426ebaf4b8d143c95b93caac59815'
    end
  end
  on_linux do
    on_intel do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.0/laps_linux_amd64.tar.gz'
      sha256 '81a8c22fb4b6a2ef7bb173684780a809eac3ac0a70b7063d3e363603e6328243'
    end
    on_arm do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.0/laps_linux_arm64.tar.gz'
      sha256 '6a218dc980d24b8bec1a28f0f45eba6ef9531c438e155d786cfc8f1996ac7369'
    end
  end
  def install
    bin.install 'laps'
  end
  test do
    system bin/'laps', '--version'
  end
end
