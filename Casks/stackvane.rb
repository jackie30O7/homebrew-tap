cask "stackvane" do
  version "2.35.0"
  sha256 "ca87bd90659854e4b85c10eb8d8d3004f7ca88b07f76c18297e6616c0fe2b4b8"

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
