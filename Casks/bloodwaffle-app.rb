cask "bloodwaffle-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5"
  sha256 arm:   "529bdaf882a2c8a3a7dbb963999d40a455d3254526d2e951edc4fab7c5c4de64",
         intel: "8e6b6a7a8d2ad32cd4690f0094c776276cca9819af88e734565c0a9444659367"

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
