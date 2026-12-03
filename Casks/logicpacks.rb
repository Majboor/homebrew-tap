cask "logicpacks" do
  version "2.0.0"
  sha256 "8dc661b2ba59617f5d51a6780612ac3f97e3fd26d54f6fc80ec3b485d9535ba5"

  url "https://github.com/Majboor/cherry-note-taker/releases/download/v#{version}/LogicPacks-#{version}.dmg"
  name "LogicPacks"
  desc "LogicPacks spaces, packs, invites and keys, plus menu-bar notes (formerly Cherry)"
  homepage "https://cherry.waleeds.world/"

  depends_on macos: ">= :sonoma"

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
