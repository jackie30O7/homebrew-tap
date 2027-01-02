cask "hopsheet" do
  version "4.23.6"
  sha256 "8e47ddd7e153d2f7cfc3b8009e0c6480d8d70d96559c5f02797d1f499ca9ae39"

  url "https://github.com/jackie30O7/Hopsheet/releases/download/v#{version}/Hopsheet.dmg"
  name "Hopsheet"
  desc "Folder switcher for Open and Save dialogs"
  homepage "https://github.com/jackie30O7/Hopsheet"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Hopsheet.app"

  uninstall quit: "app.hopsheet"

  zap trash: [
    "~/Library/Application Support/Hopsheet",
    "~/Library/Caches/app.hopsheet",
    "~/Library/HTTPStorages/app.hopsheet",
    "~/Library/HTTPStorages/app.hopsheet.binarycookies",
    "~/Library/Preferences/app.hopsheet.plist",
  ]

  caveats <<~EOS
    Hopsheet is self-signed and not notarized, so macOS blocks its first launch.
    To allow it, open Hopsheet once, then go to
      System Settings → Privacy & Security
    and click "Open Anyway".

    If you added the Finder toolbar button, use
      Settings → Advanced → Uninstall Hopsheet…
    in the app before running `brew uninstall`, which can't remove the button.
  EOS
end
