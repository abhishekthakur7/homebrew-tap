cask "first-mate" do
  version "0.3.1"
  sha256 "cfa695242a0588460a0424abf9b144d5f8ce7ec9856bb3b4c1bac5d057c66e53"

  url "https://github.com/abhishekthakur7/firstmate/releases/download/v#{version}/firstmate-#{version}.dmg"
  name "First Mate"
  desc "System monitor that counts by app instead of by process"
  homepage "https://abhishekthakur7.github.io/firstmate/"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "First Mate.app"

  uninstall quit: "dev.firstmate.FirstMate"

  zap trash: [
    "~/Library/Application Support/First Mate",
    "~/Library/Preferences/dev.firstmate.FirstMate.plist",
  ]

  caveats <<~EOS
    First Mate is not notarised by Apple yet, so macOS blocks it the first time.
    Open System Settings, go to Privacy & Security and choose Open Anyway.
  EOS
end
