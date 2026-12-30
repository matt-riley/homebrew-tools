cask "bloodwaffle-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8"
  sha256 arm:   "6e81ffa04b6c666ed1b8f4b5cf04fe6fe3896d58038f66eea9190894747eff0d",
         intel: "d9fd516bb178eafc92196fd7e47b9850b2d0b2f40e7e293fb006e3610f88a6dd"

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
