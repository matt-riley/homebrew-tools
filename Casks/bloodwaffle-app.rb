cask "bloodwaffle-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6"
  sha256 arm:   "25742a161bf5d40f450c666073b8e8fc93d3cfc400644c490f2f1505acb3064a",
         intel: "7908c0dbe0c0f8c46d083604b276a8958865b72462e56be557a95caac0c9f84f"

  # Keep the cask's quarantined download in a separate cache entry from the CLI.
  url "https://github.com/matt-riley/bloodwaffle/releases/download/v#{version}/bloodwaffle_darwin_#{arch}.tar.gz?download=1"
  name "Bloodwaffle"
  desc "Self-hosted coding workspace with a built-in agent"
  homepage "https://github.com/matt-riley/bloodwaffle"

  depends_on macos: :sequoia

  app "Bloodwaffle.app"

  uninstall quit: "me.mattriley.bloodwaffle"

  caveats <<~EOS
    Bloodwaffle.app is ad-hoc signed and has no Apple notarization.
    Gatekeeper may block it. You can build locally or use the CLI in a browser.
    https://github.com/matt-riley/bloodwaffle#build-from-source
  EOS
end
