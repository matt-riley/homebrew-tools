# frozen_string_literal: true
# Managed by CI.
class Bloodwaffle < Formula
  desc 'Self-hosted coding workspace with a built-in agent'
  homepage 'https://github.com/matt-riley/bloodwaffle'
  version '0.1.0'
  license 'MIT'
  on_macos do
    on_intel do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.0/bloodwaffle_darwin_amd64.tar.gz'
      sha256 '2999a0e016849818a23624c00a4a09eea40629f251fdd5f87d7899be4f49564d'
    end
    on_arm do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.0/bloodwaffle_darwin_arm64.tar.gz'
      sha256 'e9cba4ef7706c90c3af91167944c6a2beb0d4edfbaf09bef34678e9cc6c23ff5'
    end
  end
  on_linux do
    on_intel do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.0/bloodwaffle_linux_amd64.tar.gz'
      sha256 'c206d86003a773d34f887365b07b5c218ed0fcd9c1b9124ec9437447813808f3'
    end
    on_arm do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.0/bloodwaffle_linux_arm64.tar.gz'
      sha256 '9f8133bbe5236190c28585b6be220641ccaacd4d4517b61cdb7428f31afecc93'
    end
  end
  def install
    bin.install 'bloodwaffle'
  end
  test do
    system bin/'bloodwaffle', '--version'
  end
end
