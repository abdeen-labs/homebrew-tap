cask "daze" do
  version "1.1"
  sha256 "b846a3f6dfc158d2f9929e6defe8cc732c5e1a5599b5fc08293bb0e4abac2df7"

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
