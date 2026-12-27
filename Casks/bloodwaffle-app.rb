cask "bloodwaffle-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0"
  sha256 arm:   "e9cba4ef7706c90c3af91167944c6a2beb0d4edfbaf09bef34678e9cc6c23ff5",
         intel: "2999a0e016849818a23624c00a4a09eea40629f251fdd5f87d7899be4f49564d"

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
