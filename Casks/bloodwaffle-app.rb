cask "bloodwaffle-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.4"
  sha256 arm:   "fd675812bb31bddc77ee1f5ea8f0f895ab54312a659fffe9712c7be373c1420f",
         intel: "f2ab1d8a8c94f44aed935d7f442927612a71fcd27e1a433b7573d55438c03f7e"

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
