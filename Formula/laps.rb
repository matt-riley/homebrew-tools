# frozen_string_literal: true
# Managed by CI.
class Laps < Formula
  desc 'Profile tool use in Pi, Codex, Claude Code, Antigravity, OpenCode and Copilot'
  homepage 'https://github.com/matt-riley/laps'
  version '0.1.8'
  license 'GPL-3.0-only'
  on_macos do
    on_intel do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.8/laps_darwin_amd64.tar.gz'
      sha256 '600580884d13754dfe6240ea95cd8eb2bbc52e53e673c9ada81f505e5f4726bc'
    end
    on_arm do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.8/laps_darwin_arm64.tar.gz'
      sha256 '36394d9175aaca64fa520411005cd4f23dddd896856372415ae12c7003385bfe'
    end
  end
  on_linux do
    on_intel do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.8/laps_linux_amd64.tar.gz'
      sha256 '653a44121ba92008ca380d89d3dce8a7eca75b750a4ca3b72167a5d5c9370312'
    end
    on_arm do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.8/laps_linux_arm64.tar.gz'
      sha256 '57d1003d59cd295660aaf90a9e071809e4ad5e4e3ce3a381eda1f91126c0537f'
    end
  end
  def install
    bin.install 'laps'
  end
  test do
    system bin/'laps', '--version'
  end
end
