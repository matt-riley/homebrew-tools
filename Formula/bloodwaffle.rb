# frozen_string_literal: true
# Managed by CI.
class Bloodwaffle < Formula
  desc 'Self-hosted coding workspace with a built-in agent'
  homepage 'https://github.com/matt-riley/bloodwaffle'
  version '0.1.7'
  license 'MIT'
  on_macos do
    on_intel do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.7/bloodwaffle_darwin_amd64.tar.gz'
      sha256 'ddc6cc05544fa61b712c28f9336fe33cfa73b135c61539567472bbbdb22b7e5d'
    end
    on_arm do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.7/bloodwaffle_darwin_arm64.tar.gz'
      sha256 '0131e068cb1a2e41e4ab57d075b12468c424af78c3ad760a8a21c7e1c62858b0'
    end
  end
  on_linux do
    on_intel do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.7/bloodwaffle_linux_amd64.tar.gz'
      sha256 'c4b972182da15181e1b974ff9372e89b669b50ddaa9d1d6bffd6168792481409'
    end
    on_arm do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.7/bloodwaffle_linux_arm64.tar.gz'
      sha256 '50884e8e9eefe42af9ca71c3863cf0cffa19e8a771066c0be8992e0f38838421'
    end
  end
  def install
    bin.install 'bloodwaffle'
  end
  test do
    system bin/'bloodwaffle', '--version'
  end
end
