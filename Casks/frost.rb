cask "frost" do
  version "2.2.4"
  sha256 "31ef6df5e4a8b8500086af9e52903d7d16d34a8f3815952b4325d3d63762df38"

  url "https://github.com/abdeen-labs/frost/releases/download/v#{version}/Frost-#{version}.dmg",
      verified: "github.com/abdeen-labs/frost/"
  name "Frost"
  desc "Menu bar app that blocks keyboard, mouse and trackpad input"
  homepage "https://frost.abdeen.dev/"

  livecheck do
    url "https://updates.abdeen.industries/frost/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Frost.app"

  uninstall quit: "dev.abdeen.frost"

  zap trash: [
    "~/Library/Caches/dev.abdeen.frost",
    "~/Library/HTTPStorages/dev.abdeen.frost",
    "~/Library/Preferences/dev.abdeen.frost.plist",
  ]
end
