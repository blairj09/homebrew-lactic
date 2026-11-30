cask "lactic" do
  version "0.3.11"
  sha256 "a0c9f8918f8b3cd3c97cbef9fa5f1467e6041aad50babe45d397e54c5120a7f5"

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
