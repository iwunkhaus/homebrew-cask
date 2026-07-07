cask "bosun" do
  version "1.2.4"
  sha256 "82fab777d5a40e6b2731b1c6883830e2cc11be3db2c6131b851847e54274379e"

  url "https://dl.bosun.dev/Bosun-#{version}.dmg"
  name "Bosun"
  desc "Menu bar network port, tunnel, VPN, and Docker visibility tool"
  homepage "https://bosun.dev/"

  livecheck do
    url "https://dl.bosun.dev/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Bosun.app"

  uninstall quit: "dev.cuprite.bosun"

  zap trash: [
    "~/Library/Application Support/Bosun",
    "~/Library/Application Support/CrashReporter/Bosun_*.plist",
    "~/Library/Caches/dev.cuprite.bosun",
    "~/Library/HTTPStorages/dev.cuprite.bosun",
    "~/Library/Preferences/dev.cuprite.bosun.plist",
  ]
end
