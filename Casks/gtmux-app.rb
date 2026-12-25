# Published by gtmux's release flow. DO NOT EDIT.
cask "gtmux-app" do
  version "1.0.269"
  sha256 "77feb411ace9b9e2884e25882ceb21f4b32023df9554979c4f669200d5719ced"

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
