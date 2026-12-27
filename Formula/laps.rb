# frozen_string_literal: true
# Managed by CI.
class Laps < Formula
  desc 'Profile tool use in Pi, Codex, Claude Code, Antigravity, OpenCode and Copilot'
  homepage 'https://github.com/matt-riley/laps'
  version '0.1.13'
  license 'GPL-3.0-only'
  on_macos do
    on_intel do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.13/laps_darwin_amd64.tar.gz'
      sha256 '8fde6aebc3945150a2a1497d6ec86217ba3b633aa370772322da9dd0bf661aad'
    end
    on_arm do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.13/laps_darwin_arm64.tar.gz'
      sha256 '24e44434ae9f37a40724372e2f035b4314974d5e034b8a9eed12a464539cdd12'
    end
  end
  on_linux do
    on_intel do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.13/laps_linux_amd64.tar.gz'
      sha256 'b491d533d33cbbd26955e48b5f21c1122793a64923ae983843c90196e984411f'
    end
    on_arm do
      url 'https://github.com/matt-riley/laps/releases/download/v0.1.13/laps_linux_arm64.tar.gz'
      sha256 'cb7ef1a284a9f4734ca4552174e712787e3a77e8960c4c2fba86b647a981ef0f'
    end
  end
  def install
    bin.install 'laps'
  end
  test do
    system bin/'laps', '--version'
  end
end
