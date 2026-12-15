cask "lactic" do
  version "0.3.12"
  sha256 "bc1f965cf2fd7bacaa91a567ec4e1aeb132d183ff69913950ae30e14cd2951f6"

  url "https://github.com/blairj09/lactic/releases/download/v#{version}/Lactic_#{version}_universal.dmg"
  name "Lactic"
  desc "Open-source structured cycling training"
  homepage "https://lactic.fit/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Lactic updates itself in the app; brew upgrade also works.
  auto_updates true
  depends_on :macos

  app "Lactic.app"

  zap trash: [
    "~/Library/Application Support/fit.lactic.app",
    "~/Library/Caches/fit.lactic.app",
    "~/Library/Preferences/fit.lactic.app.plist",
    "~/Library/Saved Application State/fit.lactic.app.savedState",
    "~/Library/WebKit/fit.lactic.app",
  ]
end
