cask "first-mate" do
  version "0.3.0"
  sha256 "80cdd1d2c2f5ec568246bb348a49ca72925a31064b29a58f219be0ca3e1d39df"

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
