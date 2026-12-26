# frozen_string_literal: true
# Managed by CI.
class Laps < Formula
  desc 'Profile tool use in Pi, Codex, Claude Code, Antigravity, OpenCode and Copilot'
  homepage 'https://github.com/matt-riley/laps'
  version '0.1.7'
  license 'GPL-3.0-only'
  on_macos do
    on_intel do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.7/laps_darwin_amd64.tar.gz'
      sha256 'afb0639d38585f113f4f341f01583ea5cb5f10335c91876978e3c1e10ed12d87'
    end
    on_arm do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.7/laps_darwin_arm64.tar.gz'
      sha256 'f1a7ab805122df7fba01c347428f596a83a75d99e79f6e1c1d5882afe3fdf20b'
    end
  end
  on_linux do
    on_intel do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.7/laps_linux_amd64.tar.gz'
      sha256 'f8a7f6fa86516b3128c60b63084af9c2fbfa52e3b1ed66682a15298167142768'
    end
    on_arm do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.7/laps_linux_arm64.tar.gz'
      sha256 '75e7fd1f147f0cef68339f7b44f6435435bd5cbf8e6c3d3cf58b5fbe562375a4'
    end
  end
  def install
    bin.install 'laps'
  end
  test do
    system bin/'laps', '--version'
  end
end
