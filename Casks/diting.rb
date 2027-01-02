# typed: false
# frozen_string_literal: true

# Published by diting's release workflow. DO NOT EDIT.
cask "diting" do
  arch arm: "arm64", intel: "x86_64"

  version "3.5.0"
  sha256 arm:   "c33e134adab417a05de36b87d6b0f5adceed9dd71abcc8bdc91f331dfaf681bc",
         intel: "f60efe8ffe71c5953a7eb58fd81c12516e5d02d703fb7faf4c6ae335a349c29e"

  url "https://github.com/chenchaoyi/diting/releases/download/v#{version}/diting-#{version}-darwin-#{arch}.tar.gz"
  name "diting"
  desc "Real-time listening post and menu-bar sentinel for Wi-Fi, BLE, LAN, and RF"
  homepage "https://github.com/chenchaoyi/diting"

  livecheck do
    skip "Auto-generated on release."
  end

  depends_on macos: :ventura

  app "diting-#{version}/share/diting.app"
  binary "diting-#{version}/libexec/diting/diting", target: "diting"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/diting-#{version}/libexec/diting"]
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/diting.app"]
  end

  uninstall launchctl: [
              "dev.ccy.diting.daemon",
              "dev.ccy.diting.menubar",
            ],
            quit:      "dev.ccy.diting.desktop"

  zap trash: [
    "~/.config/diting",
    "~/.diting",
    "~/Library/Application Support/diting",
    "~/Library/LaunchAgents/dev.ccy.diting.daemon.plist",
    "~/Library/LaunchAgents/dev.ccy.diting.menubar.plist",
    "~/Library/Preferences/dev.ccy.diting.desktop.plist",
  ]
end
