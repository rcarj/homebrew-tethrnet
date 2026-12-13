cask "tethrnet" do
  version "1.17.1"
  sha256 "0f1846c7d3b27173cc3a56373f6ec1b4c087028c6652cc2911ff9ebd686f039b"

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
