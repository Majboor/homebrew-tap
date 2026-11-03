cask "cherry" do
  version "1.9.0"
  sha256 "53225d1dcfe542af7bd0e7e6e474df1f8b23461546a6d51a3ba312578e892b2d"

  url "https://cherry.waleeds.world/Cherry-#{version}.dmg"
  name "Cherry"
  desc "Menu-bar notes app with a clipboard history"
  homepage "https://cherry.waleeds.world/"

  depends_on macos: ">= :sonoma"

  app "Cherry.app"

  uninstall quit: "com.hico.nasnotes"

  zap trash: "~/Library/Preferences/com.hico.nasnotes.plist"
end
