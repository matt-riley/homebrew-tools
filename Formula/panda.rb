# frozen_string_literal: true
# Managed by CI.
class Panda < Formula
  desc 'Modular Rust coding harness with a native macOS sandbox'
  homepage 'https://github.com/matt-riley/panda'
  version '0.1.27'
  on_macos do
    on_intel do
      url 'https://github.com/matt-riley/panda/releases/download/v0.1.27/panda_darwin_amd64.tar.gz'
      sha256 '0ec282417aefe5f9ce1fc53ce6e41417c4defdc17ccefd73d280066d72a4a1d8'
    end
    on_arm do
      url 'https://github.com/matt-riley/panda/releases/download/v0.1.27/panda_darwin_arm64.tar.gz'
      sha256 '7c828fda9d16b50393f8ba2c707f825b95b5c3adfa141d5faacaaa3eaa3c4a7d'
    end
  end
  def install
    bin.install 'panda'
  end
  test do
    system bin/'panda', '--version'
  end
end
