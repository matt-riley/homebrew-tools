# frozen_string_literal: true
# Managed by CI.
class Laps < Formula
  desc 'Profile tool use in Pi, Codex, Claude Code and Antigravity sessions'
  homepage 'https://github.com/matt-riley/laps'
  version '0.1.3'
  license 'GPL-3.0-only'
  on_macos do
    on_intel do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.3/laps_darwin_amd64.tar.gz'
      sha256 '0ef2a0f7810d4e211eb7800a07efc314a5d6f57b99360682cb6fa4df1e4aa25b'
    end
    on_arm do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.3/laps_darwin_arm64.tar.gz'
      sha256 'f7063e653bd04da5e286e98a6334ff5a36166d4a380e6dccf0a20a40dff64367'
    end
  end
  on_linux do
    on_intel do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.3/laps_linux_amd64.tar.gz'
      sha256 'b82735da12e73ffc50fccebf1c859cd235cbbab0418bc466d1a52216e1959079'
    end
    on_arm do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.3/laps_linux_arm64.tar.gz'
      sha256 'e08e2b0c1ed5d8949247303adea07bae78da8843fbafc88a98c7f9ebdbad4988'
    end
  end
  def install
    bin.install 'laps'
  end
  test do
    system bin/'laps', '--version'
  end
end
