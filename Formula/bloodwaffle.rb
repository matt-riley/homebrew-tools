# frozen_string_literal: true
# Managed by CI.
class Bloodwaffle < Formula
  desc 'Self-hosted coding workspace with a built-in agent'
  homepage 'https://github.com/matt-riley/bloodwaffle'
  version '0.1.8'
  license 'MIT'
  on_macos do
    on_intel do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.8/bloodwaffle_darwin_amd64.tar.gz'
      sha256 'd9fd516bb178eafc92196fd7e47b9850b2d0b2f40e7e293fb006e3610f88a6dd'
    end
    on_arm do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.8/bloodwaffle_darwin_arm64.tar.gz'
      sha256 '6e81ffa04b6c666ed1b8f4b5cf04fe6fe3896d58038f66eea9190894747eff0d'
    end
  end
  on_linux do
    on_intel do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.8/bloodwaffle_linux_amd64.tar.gz'
      sha256 'b8ba6602f27f88a773e08f29621524b9b8afbfd776e4b9d2b3327a7af8261127'
    end
    on_arm do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.8/bloodwaffle_linux_arm64.tar.gz'
      sha256 'd1cb22deece9127a20446e0a94a7522475c9e0e6db6894bd03695b668f69fe33'
    end
  end
  def install
    bin.install 'bloodwaffle'
  end
  test do
    system bin/'bloodwaffle', '--version'
  end
end
