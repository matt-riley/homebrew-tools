# frozen_string_literal: true
# Managed by CI.
class Deadwood < Formula
  desc 'Unused file and dependency analysis for TypeScript, Rust, Go and Lua'
  homepage 'https://github.com/matt-riley/deadwood'
  version '0.1.4'
  license 'MIT'
  on_macos do
    on_intel do
      url 'https://github.com/matt-riley/deadwood/releases/download/v0.1.4/deadwood_darwin_amd64.tar.gz'
      sha256 'b7fb443dea3d89667ab80fcedd0d5ccee98b7c2663387cb54ab389391308c8f6'
    end
    on_arm do
      url 'https://github.com/matt-riley/deadwood/releases/download/v0.1.4/deadwood_darwin_arm64.tar.gz'
      sha256 '7780411d35fa7852a2858f8b772bb522bea19fd77642be38e8936aa10028d998'
    end
  end
  on_linux do
    on_intel do
      url 'https://github.com/matt-riley/deadwood/releases/download/v0.1.4/deadwood_linux_amd64.tar.gz'
      sha256 '12fdf333a3ebe2858de1470a7735634b4d7b60a31a46f15d7118ad86983324f8'
    end
    on_arm do
      url 'https://github.com/matt-riley/deadwood/releases/download/v0.1.4/deadwood_linux_arm64.tar.gz'
      sha256 'a8af84c823115d721dadeca7750a0198174138dc924d6d971c37454b4908ae40'
    end
  end
  def install
    bin.install 'deadwood'
  end
  test do
    system bin/'deadwood', '--version'
  end
end
