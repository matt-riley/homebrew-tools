# frozen_string_literal: true
# Managed by CI.
class Laps < Formula
  desc 'Profile Pi and Codex sessions and replay read-only thresholds'
  homepage 'https://github.com/matt-riley/laps'
  version '0.1.1'
  license 'GPL-3.0-only'
  on_macos do
    on_intel do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.1/laps_darwin_amd64.tar.gz'
      sha256 'a1f749b537c29b81dcdab55965235e4eed0125727498708f100d6cc26c0bf259'
    end
    on_arm do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.1/laps_darwin_arm64.tar.gz'
      sha256 '779408754d1fea3c2a0fb68f8bb8ba99c6fe89b61e59b0cfa999a620c00f8044'
    end
  end
  on_linux do
    on_intel do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.1/laps_linux_amd64.tar.gz'
      sha256 'e1cee05634418a93dd5f15d33ebf0df9c19b9308fa881fa8610cc48ef97be93c'
    end
    on_arm do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.1/laps_linux_arm64.tar.gz'
      sha256 'd5c4c555aa983ee3ef9c409c969f6a95b416d59a5f8493fb31f0a60f4e670bca'
    end
  end
  def install
    bin.install 'laps'
  end
  test do
    system bin/'laps', '--version'
  end
end
