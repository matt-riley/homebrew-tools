# frozen_string_literal: true
# Managed by CI.
class Bloodwaffle < Formula
  desc 'Self-hosted coding workspace with a built-in agent'
  homepage 'https://github.com/matt-riley/bloodwaffle'
  version '0.1.2'
  license 'MIT'
  on_macos do
    on_intel do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.2/bloodwaffle_darwin_amd64.tar.gz'
      sha256 '245c2d5092e460c71ab041d0f2931fbbe6e1bcae767917323929036c2c5ee75d'
    end
    on_arm do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.2/bloodwaffle_darwin_arm64.tar.gz'
      sha256 'e9677a5f5bd128a1d03cb6ab9416d5d1ef387f46e130d2fbe5223529e3cf5326'
    end
  end
  on_linux do
    on_intel do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.2/bloodwaffle_linux_amd64.tar.gz'
      sha256 'e7ca682c8c745e5ce4e1ead609eb00f4c4fea637cd9a1f10ddb0076dea731ace'
    end
    on_arm do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.2/bloodwaffle_linux_arm64.tar.gz'
      sha256 '04d4e10ebad08fd7e1d361cd4314e0a6f7c419155725e618fe7066f9943995f4'
    end
  end
  def install
    bin.install 'bloodwaffle'
  end
  test do
    system bin/'bloodwaffle', '--version'
  end
end
