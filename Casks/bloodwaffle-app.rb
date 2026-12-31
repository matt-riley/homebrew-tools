cask "bloodwaffle-app" do
  version "0.2.8"
  sha256 "ebb7dfe1d0782f87df8f2b5468d82fbcd8e1bf702000fa3f85eed5a69ca14fb2"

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
