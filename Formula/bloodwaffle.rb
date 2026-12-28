# frozen_string_literal: true
# Managed by CI.
class Bloodwaffle < Formula
  desc 'Self-hosted coding workspace with a built-in agent'
  homepage 'https://github.com/matt-riley/bloodwaffle'
  version '0.1.4'
  license 'MIT'
  on_macos do
    on_intel do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.4/bloodwaffle_darwin_amd64.tar.gz'
      sha256 'f2ab1d8a8c94f44aed935d7f442927612a71fcd27e1a433b7573d55438c03f7e'
    end
    on_arm do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.4/bloodwaffle_darwin_arm64.tar.gz'
      sha256 'fd675812bb31bddc77ee1f5ea8f0f895ab54312a659fffe9712c7be373c1420f'
    end
  end
  on_linux do
    on_intel do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.4/bloodwaffle_linux_amd64.tar.gz'
      sha256 '7272607b72f98d5ba5b9060c037ea69dd207f5c20f17d238570ca68139f6bb82'
    end
    on_arm do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.4/bloodwaffle_linux_arm64.tar.gz'
      sha256 '4ee5b3b5abbcc3d5a63b223a76d1d61fafe127c80a603b9121c6b25b306b5828'
    end
  end
  def install
    bin.install 'bloodwaffle'
  end
  test do
    system bin/'bloodwaffle', '--version'
  end
end
