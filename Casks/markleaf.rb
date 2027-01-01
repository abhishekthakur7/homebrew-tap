cask "markleaf" do
  version "0.1.1"
  sha256 "3af54c0de26f85b2d251d45fd8d3c143903aafc3bdd754cba3994206db561292"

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
