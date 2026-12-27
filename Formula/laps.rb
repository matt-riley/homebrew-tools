# frozen_string_literal: true
# Managed by CI.
class Laps < Formula
  desc 'Profile tool use in Pi, Codex, Claude Code, Antigravity, OpenCode and Copilot'
  homepage 'https://github.com/matt-riley/laps'
  version '0.1.12'
  license 'GPL-3.0-only'
  on_macos do
    on_intel do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.12/laps_darwin_amd64.tar.gz'
      sha256 '6a5ca9b80f078fd4433e353d429ca30defb52ef0261d1656d0a0a8385144ebb1'
    end
    on_arm do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.12/laps_darwin_arm64.tar.gz'
      sha256 'fbbed34f7381a7fc16675736d85b4ed501da9feef8bcecd03f89274d6b9327fd'
    end
  end
  on_linux do
    on_intel do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.12/laps_linux_amd64.tar.gz'
      sha256 'ea8311287c2e89bc38b46e6378c8a6cda5ef86544b744fc2d48da683392e3ead'
    end
    on_arm do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.12/laps_linux_arm64.tar.gz'
      sha256 'b642c4cd93d36ef93eb7f54130c9fa1e086246dbb041e33423c4491a01df48e3'
    end
  end
  def install
    bin.install 'laps'
  end
  test do
    system bin/'laps', '--version'
  end
end
