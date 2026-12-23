cask "barvane" do
  version "1.4.0"
  sha256 "3a70c63c979bed7fc482d615b996d6c142034bc5b47032721a5f4cb20f6905b2"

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
