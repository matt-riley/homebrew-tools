cask "bloodwaffle-app" do
  version "0.2.7"
  sha256 "f065f6e8794fd03720eac52e2b77dc75fe9b67fd2d680e5c06119f2d3bb06840"

  # Keep the cask's quarantined download in a separate cache entry from the CLI.
  url "https://github.com/matt-riley/bloodwaffle/releases/download/v#{version}/bloodwaffle_darwin_arm64.tar.gz?download=1"
  name "Bloodwaffle"
  desc "Self-hosted coding workspace with a built-in agent"
  homepage "https://github.com/matt-riley/bloodwaffle"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Bloodwaffle.app"

  uninstall quit: "me.mattriley.bloodwaffle"
end
