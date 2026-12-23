cask "stackvane" do
  version "2.36.0"
  sha256 "b6e5a5bb829c45d57b3c00797d66cd4132e791f2e7de6f71d4fee73137b62099"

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
