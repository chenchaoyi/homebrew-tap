# typed: false
# frozen_string_literal: true

# Published by diting's release workflow. DO NOT EDIT.
cask "diting" do
  arch arm: "arm64", intel: "x86_64"

  version "3.2.2"
  sha256 arm:   "59f882d1235ebcca98128bf86970f52960df95b7eab99183b2ae5cae61cce201",
         intel: "abfa3e6b20a9f14e643068b517908034fc9137ea3a25d1f388454d0d14aacced"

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
