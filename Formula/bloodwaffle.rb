# frozen_string_literal: true
# Managed by CI.
class Bloodwaffle < Formula
  desc 'Self-hosted coding workspace with a built-in agent'
  homepage 'https://github.com/matt-riley/bloodwaffle'
  version '0.1.1'
  license 'MIT'
  on_macos do
    on_intel do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.1/bloodwaffle_darwin_amd64.tar.gz'
      sha256 '3431087ae3f016f79baef44725b63f6813c14fe853ba137ad063f1b7574d4039'
    end
    on_arm do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.1/bloodwaffle_darwin_arm64.tar.gz'
      sha256 '7349a20f9df1d169b35b2a095dae7961b923af433344e4095975b7634bfb6605'
    end
  end
  on_linux do
    on_intel do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.1/bloodwaffle_linux_amd64.tar.gz'
      sha256 '4d1e5c848ef7be7af035347d3d802a5c29d1e147d941e9755515b8c5f8edea52'
    end
    on_arm do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.1/bloodwaffle_linux_arm64.tar.gz'
      sha256 '569f4f7182f1900f90397458e663963a6f24676a07f17a15fc32887336a93f6b'
    end
  end
  def install
    bin.install 'bloodwaffle'
  end
  test do
    system bin/'bloodwaffle', '--version'
  end
end
