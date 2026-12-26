# frozen_string_literal: true
# Managed by CI.
class Laps < Formula
  desc 'Profile tool use in Pi, Codex, Claude Code, Antigravity, OpenCode and Copilot'
  homepage 'https://github.com/matt-riley/laps'
  version '0.1.5'
  license 'GPL-3.0-only'
  on_macos do
    on_intel do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.5/laps_darwin_amd64.tar.gz'
      sha256 '119001fb05db271adf5117f3525b64ce5749f1a2fb0f3bbfa960cce5e14a725d'
    end
    on_arm do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.5/laps_darwin_arm64.tar.gz'
      sha256 '489a526141e4d5c75552398308046f8beb5cdfa9affe74ed6d122c5325be4e1a'
    end
  end
  on_linux do
    on_intel do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.5/laps_linux_amd64.tar.gz'
      sha256 '0be87ade960d2bf2b4df7e06b56511c19ca866c0bbc721f63d9e572cc70013bf'
    end
    on_arm do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.5/laps_linux_arm64.tar.gz'
      sha256 'a84228a299cc3a8217d3537a9d7842ae5ed5bf6bf1fd2772d977892278d06218'
    end
  end
  def install
    bin.install 'laps'
  end
  test do
    system bin/'laps', '--version'
  end
end
