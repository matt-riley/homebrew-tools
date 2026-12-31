# frozen_string_literal: true
# Managed by CI.
class Panda < Formula
  desc 'Modular Rust coding harness with a native macOS sandbox'
  homepage 'https://github.com/matt-riley/panda'
  version '0.1.31'
  on_macos do
    on_intel do
      url 'https://github.com/matt-riley/panda/releases/download/v0.1.31/panda_darwin_amd64.tar.gz'
      sha256 'a02ed9c529b7ee6519eb11ff83899b313450ae96cd867d0418af6b59d05dfcbf'
    end
    on_arm do
      url 'https://github.com/matt-riley/panda/releases/download/v0.1.31/panda_darwin_arm64.tar.gz'
      sha256 '513927f59964fd5d7494c994d5328087ae259940a196b4c3f697eb66b48fa62b'
    end
  end
  def install
    bin.install 'panda'
  end
  test do
    system bin/'panda', '--version'
  end
end
