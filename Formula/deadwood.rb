# frozen_string_literal: true
# Managed by CI.
class Deadwood < Formula
  desc 'Unused file and dependency analysis for TypeScript, Rust, Go and Lua'
  homepage 'https://github.com/matt-riley/deadwood'
  version '0.1.5'
  license 'MIT'
  on_macos do
    on_intel do
      url 'https://github.com/matt-riley/deadwood/releases/download/v0.1.5/deadwood_darwin_amd64.tar.gz'
      sha256 '1fbf495d595aefd13afe99b95ca90f8eaca364f75053f091d0a369a343da0a7d'
    end
    on_arm do
      url 'https://github.com/matt-riley/deadwood/releases/download/v0.1.5/deadwood_darwin_arm64.tar.gz'
      sha256 '2874941ee7146c7a9e1d6a90bbfcb797d7b9b33e01bd37abf71960730ff21b83'
    end
  end
  on_linux do
    on_intel do
      url 'https://github.com/matt-riley/deadwood/releases/download/v0.1.5/deadwood_linux_amd64.tar.gz'
      sha256 '5f5e8729e0a4734de2c40b9536be03c10c24bd11544c9751b5e8205bb2a82e18'
    end
    on_arm do
      url 'https://github.com/matt-riley/deadwood/releases/download/v0.1.5/deadwood_linux_arm64.tar.gz'
      sha256 '05125c2c426af6afc6d50b4439d30339c6e367c248a83d46a190aa3b22bfc161'
    end
  end
  def install
    bin.install 'deadwood'
  end
  test do
    system bin/'deadwood', '--version'
  end
end
