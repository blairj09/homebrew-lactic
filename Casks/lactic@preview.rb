cask "lactic@preview" do
  version :latest
  sha256 :no_check

  url "https://github.com/blairj09/lactic/releases/download/preview/Lactic-Preview_universal.dmg"
  name "Lactic Preview"
  desc "Testing build of Lactic, rebuilt from every change"
  homepage "https://github.com/blairj09/lactic/releases/tag/preview"

  # Lactic Preview updates itself in the app from the rolling preview release
  # (audit doesn't allow auto_updates with version :latest).
  depends_on :macos

  app "Lactic Preview.app"

  zap trash: [
    "~/Library/Application Support/fit.lactic.preview",
    "~/Library/Caches/fit.lactic.preview",
    "~/Library/Preferences/fit.lactic.preview.plist",
    "~/Library/Saved Application State/fit.lactic.preview.savedState",
    "~/Library/WebKit/fit.lactic.preview",
  ]
end
