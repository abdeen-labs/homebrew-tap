cask "daze" do
  version "1.0"
  sha256 "e60aacc59b330eb1b29b3fa84dd839b949d857f308176beb0a4495f6d0d44dd3"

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
