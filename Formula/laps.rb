# frozen_string_literal: true
# Managed by CI.
class Laps < Formula
  desc 'Profile tool use in Pi, Codex, Claude Code, Antigravity, OpenCode and Copilot'
  homepage 'https://github.com/matt-riley/laps'
  version '0.1.11'
  license 'GPL-3.0-only'
  on_macos do
    on_intel do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.11/laps_darwin_amd64.tar.gz'
      sha256 '54f8afd3f7c7b8a89b16cc069226a311d4bace366cef2577c2c99dbfa467dd47'
    end
    on_arm do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.11/laps_darwin_arm64.tar.gz'
      sha256 'b1e0289adb3aae2d48fcfd5bbbbeaf077a1c8da11af595623474cc319d366c7b'
    end
  end
  on_linux do
    on_intel do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.11/laps_linux_amd64.tar.gz'
      sha256 'a704ba94ab0454f689c65279271d8156ca809e251d04fb465196f05fa615ef64'
    end
    on_arm do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.11/laps_linux_arm64.tar.gz'
      sha256 'cbd3ff702774649e09ac0136eb0fd0958631c7e333818cb228bac03c56128bd1'
    end
  end
  def install
    bin.install 'laps'
  end
  test do
    system bin/'laps', '--version'
  end
end
