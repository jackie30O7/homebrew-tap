cask "barvane" do
  version "1.5.0"
  sha256 "c459b486e1ab47d5685be99978e4a3c9753c48463002a55231f36a1b4444a535"

  url "https://github.com/jackie30O7/Barvane/releases/download/v#{version}/Barvane.dmg"
  name "Barvane"
  desc "Menu bar manager that shows, collects or hides app icons"
  homepage "https://github.com/jackie30O7/Barvane"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Barvane.app"

  uninstall quit: "app.barvane"

  zap trash: "~/Library/Preferences/app.barvane.plist"

  caveats <<~EOS
    Barvane is signed with a self-signed certificate and is not notarized by Apple,
    so macOS blocks the first launch. To allow it, open Barvane once, then go to
    System Settings > Privacy & Security and click Open Anyway.
  EOS
end
