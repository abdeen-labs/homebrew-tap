cask "daze" do
  version "1.2"
  sha256 "3b686777029c383f483305a595d1fdacc017ac0c627864bbcd271dca70718c4d"

  url "https://updates.abdeen.industries/daze/Daze-#{version}.dmg"
  name "Daze"
  desc "Calendar for Google, iCloud, local, and subscribed calendars"
  homepage "https://github.com/abdeen-labs/daze"

  livecheck do
    url "https://updates.abdeen.industries/daze/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Daze.app"

  uninstall quit: "dev.abdeen.calendar"

  zap trash: [
    "~/Library/Application Scripts/dev.abdeen.calendar",
    "~/Library/Containers/dev.abdeen.calendar",
  ]
end
