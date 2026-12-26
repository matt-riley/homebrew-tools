# frozen_string_literal: true
# Managed by CI.
class Laps < Formula
  desc 'Profile Pi, Codex and Claude Code sessions and spot repeated tool calls'
  homepage 'https://github.com/matt-riley/laps'
  version '0.1.2'
  license 'GPL-3.0-only'
  on_macos do
    on_intel do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.2/laps_darwin_amd64.tar.gz'
      sha256 '732e7f815f2fd1e57bb0b2243f1a516bdda570835958e1965c58d09a52da9dca'
    end
    on_arm do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.2/laps_darwin_arm64.tar.gz'
      sha256 '12531f28968f5382610e4992a6c58792eadf86ef69734b43ac372dd57cbbbae7'
    end
  end
  on_linux do
    on_intel do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.2/laps_linux_amd64.tar.gz'
      sha256 'e489c7c0eb867cc317b8e128208937a00daaba5bf5e41251d60754e7677b41a1'
    end
    on_arm do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.2/laps_linux_arm64.tar.gz'
      sha256 '0d5827006f27016ed0f62318f0d8002fdcff4ccceee09d17fdd12e3e80756460'
    end
  end
  def install
    bin.install 'laps'
  end
  test do
    system bin/'laps', '--version'
  end
end
