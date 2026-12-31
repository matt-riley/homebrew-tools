cask "bloodwaffle-app" do
  version "0.2.6"
  sha256 "e527ecc7f7c2f4888d5b1ffffc7202b3e0837f0090be8f8d139562fac3acfbf1"

  # Keep the cask's quarantined download in a separate cache entry from the CLI.
  url "https://github.com/matt-riley/bloodwaffle/releases/download/v#{version}/bloodwaffle_darwin_arm64.tar.gz?download=1"
  name "Bloodwaffle"
  desc "Self-hosted coding workspace with a built-in agent"
  homepage "https://github.com/matt-riley/bloodwaffle"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Bloodwaffle.app"

  uninstall quit: "me.mattriley.bloodwaffle"

  caveats <<~EOS
    Bloodwaffle.app is ad-hoc signed and has no Apple notarization.
    Gatekeeper may block it. You can build locally or use the CLI in a browser.
    https://github.com/matt-riley/bloodwaffle#build-from-source
  EOS
end
