cask "markdown-reader" do
  version "0.1.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/abhishekthakur7/markdown-reader/releases/download/v#{version}/markdown-reader-#{version}.dmg"
  name "Markdown Reader"
  desc "Reader and editor for Markdown, built for long documents"
  homepage "https://github.com/abhishekthakur7/markdown-reader"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Markdown Reader.app"

  uninstall quit: "app.markdownreader.MarkdownReader"

  zap trash: [
    "~/Library/Preferences/app.markdownreader.MarkdownReader.plist",
    "~/Library/Saved Application State/app.markdownreader.MarkdownReader.savedState",
  ]

  caveats <<~EOS
    Markdown Reader is not notarised by Apple yet, so macOS blocks it the first time.
    Open System Settings, go to Privacy & Security and choose Open Anyway.
  EOS
end
