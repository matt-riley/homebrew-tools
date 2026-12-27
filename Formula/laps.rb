# frozen_string_literal: true
# Managed by CI.
class Laps < Formula
  desc 'Profile tool use in Pi, Codex, Claude Code, Antigravity, OpenCode and Copilot'
  homepage 'https://github.com/matt-riley/laps'
  version '0.1.9'
  license 'GPL-3.0-only'
  on_macos do
    on_intel do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.9/laps_darwin_amd64.tar.gz'
      sha256 '3255625aa1c6a9fa40dd48cc2b5b7f35c11fd3f2e4f963037b2e591947b57e34'
    end
    on_arm do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.9/laps_darwin_arm64.tar.gz'
      sha256 'fc72dbb1ae47a5b2bb4c51ea0b9b1b23e41a564e2942901d53061e009d6a78e4'
    end
  end
  on_linux do
    on_intel do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.9/laps_linux_amd64.tar.gz'
      sha256 '21a3444cbb506004a41c2eb87f3ea6545e21a1fe5d9cf07b87013b0ab1840861'
    end
    on_arm do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.9/laps_linux_arm64.tar.gz'
      sha256 '179252ec1cbbb6076ea8dfd7d103d88d4f546757f9015dfc34e0c84443364ebc'
    end
  end
  def install
    bin.install 'laps'
  end
  test do
    system bin/'laps', '--version'
  end
end
