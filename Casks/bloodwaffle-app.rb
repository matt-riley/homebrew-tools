cask "bloodwaffle-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.9"
  sha256 arm:   "3e9ce46a27035d6393c1c59f98988ba3a3d877d9a4a0179dc7073e255c58b9b3",
         intel: "96913bc77f41fb08a14657524cfd33339fa984c59d6e3ae19774194745fe69e4"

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
