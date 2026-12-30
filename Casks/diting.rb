# typed: false
# frozen_string_literal: true

# Published by diting's release workflow. DO NOT EDIT.
cask "diting" do
  arch arm: "arm64", intel: "x86_64"

  version "3.0.0"
  sha256 arm:   "69035f637e6c90408505bf759ec410b926855241201e260a82931f1d9e7174f7",
         intel: "cf276676d8a43e6c9dedcc91e7339d1be0cc6c81cc36a6da8cb96dbe6f22cc1d"

  url "https://github.com/chenchaoyi/diting/releases/download/v#{version}/diting-#{version}-darwin-#{arch}.tar.gz"
  name "diting"
  desc "Real-time listening post and menu-bar sentinel for Wi-Fi, BLE, LAN, and RF"
  homepage "https://github.com/chenchaoyi/diting"

  livecheck do
    skip "Auto-generated on release."
  end

  depends_on macos: ">= :ventura"

  app "diting-#{version}/share/diting.app"
  binary "diting-#{version}/libexec/diting/diting", target: "diting"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/diting-#{version}/libexec/diting"]
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/diting.app"]
  end

  uninstall quit: "dev.ccy.diting.desktop"

  zap trash: [
    "~/.config/diting",
    "~/.diting",
    "~/Library/Application Support/diting",
    "~/Library/LaunchAgents/dev.ccy.diting.daemon.plist",
    "~/Library/Preferences/dev.ccy.diting.desktop.plist",
  ]
end
