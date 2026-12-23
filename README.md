# Homebrew tap

[Homebrew](https://brew.sh) casks for macOS apps by [jackie30O7](https://github.com/jackie30O7).

| Cask | App | Install |
|---|---|---|
| `hopsheet` | [Hopsheet](https://github.com/jackie30O7/Hopsheet): folder switcher for Open and Save dialogs | `brew install --cask jackie30O7/tap/hopsheet` |
| `findlatch` | [Findlatch](https://github.com/jackie30O7/Findlatch): keyboard launcher | `brew install --cask jackie30O7/tap/findlatch` |
| `barvane` | [Barvane](https://github.com/jackie30O7/Barvane): menu bar manager for macOS 27 | `brew install --cask jackie30O7/tap/barvane` |
| `stackvane` | [Stackvane](https://github.com/jackie30O7/Stackvane): app and package update manager | `brew install --cask jackie30O7/tap/stackvane` |

Installing by the full name shown above adds this tap and trusts only that cask. The apps are self-signed and not notarized, so macOS blocks the first launch. To allow it, go to **System Settings → Privacy & Security** and click **Open Anyway**.

Update with `brew upgrade --cask hopsheet`. Remove with `brew uninstall --cask hopsheet`; add `--zap` to delete the settings too.

Report problems with an app in that app's own repository.

---

# Homebrew 安裝來源

jackie30O7 的 macOS App，用 [Homebrew](https://brew.sh/zh-tw/) 安裝。

| Cask | App | 安裝 |
|---|---|---|
| `hopsheet` | [Hopsheet](https://github.com/jackie30O7/Hopsheet/blob/main/README.zh-TW.md)：開啟和儲存對話框的資料夾切換工具 | `brew install --cask jackie30O7/tap/hopsheet` |
| `findlatch` | [Findlatch](https://github.com/jackie30O7/Findlatch/blob/main/README.zh-TW.md)：鍵盤啟動器 | `brew install --cask jackie30O7/tap/findlatch` |
| `barvane` | [Barvane](https://github.com/jackie30O7/Barvane/blob/main/README.zh-TW.md)：macOS 27 選單列圖示管理工具 | `brew install --cask jackie30O7/tap/barvane` |
| `stackvane` | [Stackvane](https://github.com/jackie30O7/Stackvane/blob/main/README.zh-TW.md)：App 與套件的更新管理工具 | `brew install --cask jackie30O7/tap/stackvane` |

用上面的完整名稱安裝，會自動加入這個來源，並且只信任那一個 cask。App 使用自簽憑證、未經 Apple 公證，因此 macOS 會阻擋第一次啟動。請到 **系統設定 → 隱私權與安全性**，按 **強制打開**。

更新：`brew upgrade --cask hopsheet`。移除：`brew uninstall --cask hopsheet`，加上 `--zap` 會一併刪除設定。

App 的問題請到各自的專案回報。
