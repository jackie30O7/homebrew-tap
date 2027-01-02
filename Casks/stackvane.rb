cask "stackvane" do
  version "2.39.0"
  sha256 "ff040e1336c62cfedfa47f251157d0aa45aad2086775dcf6eda823eaa0fa4bb3"

  url "https://github.com/jackie30O7/Stackvane/releases/download/v#{version}/Stackvane.dmg"
  name "Stackvane"
  desc "Menu bar app that lists and updates apps and packages"
  homepage "https://github.com/jackie30O7/Stackvane"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Stackvane.app"

  uninstall quit: "local.stackvane"

  zap trash: [
    "~/Library/Application Support/Stackvane",
    "~/Library/Caches/local.stackvane",
    "~/Library/HTTPStorages/local.stackvane",
    "~/Library/Preferences/local.stackvane.plist",
  ]

  caveats <<~EOS
    Stackvane is signed with a self-signed certificate and is not notarized by Apple,
    so macOS blocks the first launch. To allow it, open Stackvane once, then go to
    System Settings > Privacy & Security and click Open Anyway.
  EOS
end
