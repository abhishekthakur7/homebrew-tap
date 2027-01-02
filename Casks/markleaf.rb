cask "markleaf" do
  version "0.2.4"
  sha256 "d8ce91d30272a9b09a30dec72d6f0614ece9e1f69ed1f67b8a819acd1f00eca5"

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
