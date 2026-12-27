cask "bloodwaffle-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.1"
  sha256 arm:   "7349a20f9df1d169b35b2a095dae7961b923af433344e4095975b7634bfb6605",
         intel: "3431087ae3f016f79baef44725b63f6813c14fe853ba137ad063f1b7574d4039"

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
