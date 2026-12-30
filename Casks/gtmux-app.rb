# Published by gtmux's release flow. DO NOT EDIT.
cask "gtmux-app" do
  version "1.0.273"
  sha256 "4a5a63e0646b53ecc38e09426ae0afec41b66769dc027a6806a5f91d59ff175e"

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
