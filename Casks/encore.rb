cask "encore" do
  version "1.3.3"
  sha256 "75d30ede16891abbec45af338e9259b545ef22b4324cd19d37eba5a4ddb1be00"

  url "https://updates.abdeen.industries/encore/Encore-#{version}.dmg"
  name "Encore"
  desc "Local voice AI: text to speech, voice cloning and transcription"
  homepage "https://encore.abdeen.dev/"

  livecheck do
    url "https://updates.abdeen.industries/encore/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Encore.app"

  uninstall quit: "dev.abdeen.encore"

  zap trash: [
    "~/Library/Application Support/Encore",
    "~/Library/Caches/dev.abdeen.encore",
    "~/Library/HTTPStorages/dev.abdeen.encore",
    "~/Library/Preferences/dev.abdeen.encore.plist",
    "~/Library/Saved Application State/dev.abdeen.encore.savedState",
  ]
end
