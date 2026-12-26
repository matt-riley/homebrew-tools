# frozen_string_literal: true
# Managed by CI.
class Laps < Formula
  desc 'Profile tool use in Pi, Codex, Claude Code, Antigravity and OpenCode'
  homepage 'https://github.com/matt-riley/laps'
  version '0.1.4'
  license 'GPL-3.0-only'
  on_macos do
    on_intel do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.4/laps_darwin_amd64.tar.gz'
      sha256 '6dd975090541f20d5901ca2014531225c906f1dd401687395d67b264cfaa5da2'
    end
    on_arm do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.4/laps_darwin_arm64.tar.gz'
      sha256 '55f8d997cc7e1d7861d9c1b69fab571778618c8963e56703bf5ec75b05de1a29'
    end
  end
  on_linux do
    on_intel do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.4/laps_linux_amd64.tar.gz'
      sha256 '62f79300d218147aed2b3f59a9b2f2b7cb6604017988987c1029950b8fbf2696'
    end
    on_arm do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.4/laps_linux_arm64.tar.gz'
      sha256 '11c953b9e744a43c1fbc8974e379ec96f45a972d7171b45cd1e028eae3ead7d2'
    end
  end
  def install
    bin.install 'laps'
  end
  test do
    system bin/'laps', '--version'
  end
end
