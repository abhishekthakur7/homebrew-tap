cask "markleaf" do
  version "0.1.3"
  sha256 "3629a8777f910f233ac7fcadd21ab615b5e83826f2b30781681bc6e298660b56"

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
