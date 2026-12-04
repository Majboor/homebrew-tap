cask "logicpacks" do
  version "2.0.1"
  sha256 "c2e83ae94b256d9aa74c934e6c989e1bd9d43bffc0820f4634f24f159b8d08a9"

  url "https://github.com/Majboor/cherry-note-taker/releases/download/v#{version}/LogicPacks-#{version}.dmg"
  name "LogicPacks"
  desc "LogicPacks spaces, packs, invites and keys, plus menu-bar notes (formerly Cherry)"
  homepage "https://cherry.waleeds.world/"

  depends_on macos: :sonoma

  app "LogicPacks.app"

  uninstall quit: "io.logicpacks.app"

  zap trash: [
    "~/Library/Application Support/LogicPacks",
    "~/Library/Preferences/io.logicpacks.app.plist",
  ]

  caveats <<~EOS
    LogicPacks reads packs through the lp tool. Install it with:
      curl -fsSL https://logicpacks.io/lp.sh | sh
    Coming from Cherry: settings are copied on first launch and Cherry is quit.
  EOS
end
