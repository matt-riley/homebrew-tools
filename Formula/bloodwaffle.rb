# frozen_string_literal: true
# Managed by CI.
class Bloodwaffle < Formula
  desc 'Self-hosted coding workspace with a built-in agent'
  homepage 'https://github.com/matt-riley/bloodwaffle'
  version '0.1.3'
  license 'MIT'
  on_macos do
    on_intel do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.3/bloodwaffle_darwin_amd64.tar.gz'
      sha256 'e7e130c97d5aff964ea0e94f6fd72145c16c2b59fa6df92d3ec55d8f8742e50b'
    end
    on_arm do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.3/bloodwaffle_darwin_arm64.tar.gz'
      sha256 '046376e625877cb8b635a6ebc0d29178c8773a32dbaf5610b933d89bef38e2ca'
    end
  end
  on_linux do
    on_intel do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.3/bloodwaffle_linux_amd64.tar.gz'
      sha256 '257e6836fee79a5ac310545ee6d10eb01200622180de7bdea8ca2944d87cddf1'
    end
    on_arm do
      url 'https://github.com/matt-riley/bloodwaffle/releases/download/v0.1.3/bloodwaffle_linux_arm64.tar.gz'
      sha256 '02e1fbcfbc4b6a554babead872ec00c8865b60994fde7f402c52e213c6bb33a7'
    end
  end
  def install
    bin.install 'bloodwaffle'
  end
  test do
    system bin/'bloodwaffle', '--version'
  end
end
