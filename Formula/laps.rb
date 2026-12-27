# frozen_string_literal: true
# Managed by CI.
class Laps < Formula
  desc 'Profile tool use in Pi, Codex, Claude Code, Antigravity, OpenCode and Copilot'
  homepage 'https://github.com/matt-riley/laps'
  version '0.1.10'
  license 'GPL-3.0-only'
  on_macos do
    on_intel do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.10/laps_darwin_amd64.tar.gz'
      sha256 '66697f145148137d74c4cb0a31969c50bb8f5d5af9e62c07423044e53129004d'
    end
    on_arm do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.10/laps_darwin_arm64.tar.gz'
      sha256 '21700a74547bc62f0d8487ef81633242e2203d10654463844f16998ecf1a53d6'
    end
  end
  on_linux do
    on_intel do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.10/laps_linux_amd64.tar.gz'
      sha256 '81081490349a162dc9e8d1370f29cb72edf84d9ad337122eb8e9fc4104a45447'
    end
    on_arm do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.10/laps_linux_arm64.tar.gz'
      sha256 'e44ffed557cc16d0a6ee803fce4ee4f90b395b1d61f00f7580ecc7b91352fa3c'
    end
  end
  def install
    bin.install 'laps'
  end
  test do
    system bin/'laps', '--version'
  end
end
