cask "findlatch" do
  version "0.5.0"
  sha256 "6ad4d58a37612402281b278939bd588b7cd6a28a3bcc7b9f69c686d068477e25"

  url "https://github.com/jackie30O7/Findlatch/releases/download/v#{version}/Findlatch.dmg"
  name "Findlatch"
  desc "Keyboard launcher for apps, files, settings and clipboard history"
  homepage "https://github.com/jackie30O7/Findlatch"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Findlatch.app"

  uninstall quit: "app.findlatch"

  zap trash: [
    "~/Library/Application Support/Findlatch",
    "~/Library/Caches/app.findlatch",
    "~/Library/HTTPStorages/app.findlatch",
    "~/Library/Preferences/app.findlatch.plist",
  ]

  caveats <<~EOS
    Findlatch is signed with a self-signed certificate and is not notarized by Apple,
    so macOS blocks the first launch. To allow it, open Findlatch once, then go to
    System Settings > Privacy & Security and click Open Anyway.
  EOS
end
