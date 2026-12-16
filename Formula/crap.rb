# frozen_string_literal: true
# Managed by CI.
class Crap < Formula
  desc 'Change Risk Anti-Patterns (CRAP) scoring for TypeScript, Rust, Go and Lua'
  homepage 'https://github.com/matt-riley/crap'
  version '0.1.7'
  license 'MIT'
  on_macos do
    on_intel do
      url 'https://github.com/matt-riley/crap/releases/download/v0.1.7/crap_darwin_amd64.tar.gz'
      sha256 '5fceb791d8e2e3773567c1c0b1acc3fe293e973d91419f84e3f1b33a63729473'
    end
    on_arm do
      url 'https://github.com/matt-riley/crap/releases/download/v0.1.7/crap_darwin_arm64.tar.gz'
      sha256 '2dd8859bb7226da27bf584e8803c647fa39071f0727054a736b712d0de230470'
    end
  end
  on_linux do
    on_intel do
      url 'https://github.com/matt-riley/crap/releases/download/v0.1.7/crap_linux_amd64.tar.gz'
      sha256 '9fbec747f374aa581e839b2a1c6a8abc557afd495555107b56de64566c4867e6'
    end
    on_arm do
      url 'https://github.com/matt-riley/crap/releases/download/v0.1.7/crap_linux_arm64.tar.gz'
      sha256 '8dff876f504f20d25cb4ffd4e9e7c76422b988a010baac893e6b319092bda029'
    end
  end
  def install
    bin.install 'crap'
  end
  test do
    system bin/'crap', '--version'
  end
end
