# frozen_string_literal: true
# Managed by CI.
class Bloodwaffle < Formula
  desc 'Self-hosted coding workspace with a built-in agent'
  homepage 'https://github.com/matt-riley/bloodwaffle'
  version '0.1.6'
  license 'MIT'
  on_macos do
    on_intel do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.6/bloodwaffle_darwin_amd64.tar.gz'
      sha256 '7908c0dbe0c0f8c46d083604b276a8958865b72462e56be557a95caac0c9f84f'
    end
    on_arm do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.6/bloodwaffle_darwin_arm64.tar.gz'
      sha256 '25742a161bf5d40f450c666073b8e8fc93d3cfc400644c490f2f1505acb3064a'
    end
  end
  on_linux do
    on_intel do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.6/bloodwaffle_linux_amd64.tar.gz'
      sha256 '086b24deb14a3ba7a0dbba1fa82e52983df13a7abe709e419146f92b94a2d5e0'
    end
    on_arm do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.6/bloodwaffle_linux_arm64.tar.gz'
      sha256 '71136ad4589918a4387a063ee108f8d610f52be9ffff5638d242698c2b4764fb'
    end
  end
  def install
    bin.install 'bloodwaffle'
  end
  test do
    system bin/'bloodwaffle', '--version'
  end
end
