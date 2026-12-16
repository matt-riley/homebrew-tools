# frozen_string_literal: true
# Managed by CI.
class Deadwood < Formula
  desc 'Unused file and dependency analysis for TypeScript, Rust, Go and Lua'
  homepage 'https://github.com/matt-riley/deadwood'
  version '0.1.3'
  license 'MIT'
  on_macos do
    on_intel do
      url 'https://github.com/matt-riley/deadwood/releases/download/v0.1.3/deadwood_darwin_amd64.tar.gz'
      sha256 '11238c326459f6ed2f6a1fdfce6014e01fca36e49422fc31f3ab8b1a8e23959c'
    end
    on_arm do
      url 'https://github.com/matt-riley/deadwood/releases/download/v0.1.3/deadwood_darwin_arm64.tar.gz'
      sha256 '76983ed2577505867f7abcf77cbd8ac9d34fb058dc00554c42dd7b9ba1f4f998'
    end
  end
  on_linux do
    on_intel do
      url 'https://github.com/matt-riley/deadwood/releases/download/v0.1.3/deadwood_linux_amd64.tar.gz'
      sha256 '73ff41ff6a59ddc3466904b319dce12a1da9ab71081ebae64162885f0fb6d7d7'
    end
    on_arm do
      url 'https://github.com/matt-riley/deadwood/releases/download/v0.1.3/deadwood_linux_arm64.tar.gz'
      sha256 '2b4b5dd1adee8117154450f484b9d91b7e30f85ba943093b1936b572eeeb30f2'
    end
  end
  def install
    bin.install 'deadwood'
  end
  test do
    system bin/'deadwood', '--version'
  end
end
