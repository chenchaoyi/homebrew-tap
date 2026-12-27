# Published by gtmux's release flow. DO NOT EDIT.
cask "gtmux-app" do
  version "1.0.270"
  sha256 "77de7cf734dae4a6c8b1d197ae273c10038ce23e6768b0341e73986c62945e9d"

  url "https://github.com/chenchaoyi/gtmux/releases/download/v#{version}/Gtmux-#{version}-macos.zip"
  name "Gtmux"
  desc "Menu-bar companion for the gtmux session overview"
  homepage "https://github.com/chenchaoyi/gtmux"

  depends_on macos: :ventura

  app "Gtmux.app"

  zap trash: [
    "~/Library/Preferences/com.gtmux.menubar.plist",
  ]
end
