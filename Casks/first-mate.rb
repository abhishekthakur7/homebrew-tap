cask "first-mate" do
  version "0.2.0"
  sha256 "c9dbb4c68f0951a9585e10aa0dc3458a32281b2e2bcd1fd870d2958c52c8a093"

  url "https://github.com/abhishekthakur7/firstmate/releases/download/v#{version}/firstmate-#{version}.dmg",
      verified: "github.com/abhishekthakur7/firstmate/"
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
