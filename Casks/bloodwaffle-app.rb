cask "bloodwaffle-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.2"
  sha256 arm:   "e9677a5f5bd128a1d03cb6ab9416d5d1ef387f46e130d2fbe5223529e3cf5326",
         intel: "245c2d5092e460c71ab041d0f2931fbbe6e1bcae767917323929036c2c5ee75d"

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
