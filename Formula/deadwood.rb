# frozen_string_literal: true
# Managed by CI.
class Deadwood < Formula
  desc 'Unused file and dependency analysis for TypeScript, Rust, Go and Lua'
  homepage 'https://github.com/matt-riley/deadwood'
  version '0.1.7'
  license 'MIT'
  on_macos do
    on_intel do
      url 'https://github.com/matt-riley/deadwood/releases/download/v0.1.7/deadwood_darwin_amd64.tar.gz'
      sha256 '0c7377843b5f0cd06672e94b49c4d655cee14c5fd79b22d93457c7f6f0c59835'
    end
    on_arm do
      url 'https://github.com/matt-riley/deadwood/releases/download/v0.1.7/deadwood_darwin_arm64.tar.gz'
      sha256 '4ea45827a2eae7f35b2f2ed31dc6efc822253906ac521dd1071b1953f937b080'
    end
  end
  on_linux do
    on_intel do
      url 'https://github.com/matt-riley/deadwood/releases/download/v0.1.7/deadwood_linux_amd64.tar.gz'
      sha256 '10579d86d9ef44027cffbf107e00e9235a09e74b5b95d09bddda4e6cd5441546'
    end
    on_arm do
      url 'https://github.com/matt-riley/deadwood/releases/download/v0.1.7/deadwood_linux_arm64.tar.gz'
      sha256 '8b242d2112ba414e92c8d334ca69f63f2b95a1a5bb1783fbce42342463e568b4'
    end
  end
  def install
    bin.install 'deadwood'
  end
  test do
    system bin/'deadwood', '--version'
  end
end
