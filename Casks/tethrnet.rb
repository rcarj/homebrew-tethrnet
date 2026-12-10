cask "tethrnet" do
  version "1.14"
  sha256 "4995da3a9651baea3dc60758d3162878eadf37cc05231f0c3557f2dc2c48f1d0"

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
