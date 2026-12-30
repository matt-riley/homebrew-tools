cask "bloodwaffle-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7"
  sha256 arm:   "0131e068cb1a2e41e4ab57d075b12468c424af78c3ad760a8a21c7e1c62858b0",
         intel: "ddc6cc05544fa61b712c28f9336fe33cfa73b135c61539567472bbbdb22b7e5d"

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
