cask "bloodwaffle-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.3"
  sha256 arm:   "046376e625877cb8b635a6ebc0d29178c8773a32dbaf5610b933d89bef38e2ca",
         intel: "e7e130c97d5aff964ea0e94f6fd72145c16c2b59fa6df92d3ec55d8f8742e50b"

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
