cask "markleaf" do
  version "0.2.3"
  sha256 "321db9ff01f55bc2caa9e51596a41ea7f3119431d64d5380619577dd5ba19430"

  url "https://github.com/abhishekthakur7/markleaf/releases/download/v#{version}/markleaf-#{version}.dmg"
  name "MarkLeaf"
  desc "Reader and editor for Markdown, built for long documents"
  homepage "https://github.com/abhishekthakur7/markleaf"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "MarkLeaf.app"

  uninstall quit: "app.markleaf.MarkLeaf"

  zap trash: [
    "~/Library/Caches/app.markleaf.MarkLeaf",
    "~/Library/HTTPStorages/app.markleaf.MarkLeaf",
    "~/Library/Preferences/app.markleaf.MarkLeaf.plist",
    "~/Library/Saved Application State/app.markleaf.MarkLeaf.savedState",
    "~/Library/WebKit/app.markleaf.MarkLeaf",
  ]

  caveats <<~EOS
    MarkLeaf is not notarised by Apple yet, so macOS blocks it the first time.
    Open System Settings, go to Privacy & Security and choose Open Anyway.
  EOS
end
