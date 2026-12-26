# frozen_string_literal: true
# Managed by CI.
class Laps < Formula
  desc 'Profile tool use in Pi, Codex, Claude Code, Antigravity, OpenCode and Copilot'
  homepage 'https://github.com/matt-riley/laps'
  version '0.1.6'
  license 'GPL-3.0-only'
  on_macos do
    on_intel do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.6/laps_darwin_amd64.tar.gz'
      sha256 'a6b1454f69195fa46407d8524a8175d8b8f6ae02f8d3016808c7865852c90076'
    end
    on_arm do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.6/laps_darwin_arm64.tar.gz'
      sha256 '0f309dbb33bdeedcf437fc8162cca126260b19f46c46aa6a23ec60a5b4f88946'
    end
  end
  on_linux do
    on_intel do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.6/laps_linux_amd64.tar.gz'
      sha256 '8a7225394864b4a9d5a95a1a5283a49155502f9836150be73998f929dfa5bea5'
    end
    on_arm do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.6/laps_linux_arm64.tar.gz'
      sha256 '2b2d59f6ea93376c66cc433ebd8374a3a81d0b18eee6998ea5e8601c5d8e681b'
    end
  end
  def install
    bin.install 'laps'
  end
  test do
    system bin/'laps', '--version'
  end
end
