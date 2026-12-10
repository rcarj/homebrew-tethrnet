cask "tethrnet" do
  version "1.15.1"
  sha256 "d2f22ee0c7a3ac7f110adfd1c3751fcf6857ddff6a3bd781142272ff9b7d263f"

  url "https://tethrnet.app/releases/TethrNet-#{version}.zip"
  name "TethrNet"
  desc "Menu bar monitor for internet, processor, memory, disk, and battery"
  homepage "https://tethrnet.app/"

  livecheck do
    url "https://tethrnet.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "TethrNet.app"
  binary "#{appdir}/TethrNet.app/Contents/MacOS/TethrNet", target: "tethrnet"

  zap trash: [
    "~/Library/Application Support/TethrNet",
    "~/Library/Group Containers/UJTX9PN88U.com.rcampos.TethrNet",
    "~/Library/Preferences/com.rcampos.TethrNet.plist",
  ]
end
