# typed: false
# frozen_string_literal: true

# Published by diting's release workflow. DO NOT EDIT.
cask "diting" do
  arch arm: "arm64", intel: "x86_64"

  version "3.1.0"
  sha256 arm:   "34facc553dca83d4769151d795b77618e6a130e3dfc88f16e11932f35f6a20c8",
         intel: "1903118f5f1c084d72a52a4c7bd8e2cfa306016b275c97f8aa79d24dda45bb7c"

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

  uninstall quit: "dev.ccy.diting.desktop"

  zap trash: [
    "~/.config/diting",
    "~/.diting",
    "~/Library/Application Support/diting",
    "~/Library/LaunchAgents/dev.ccy.diting.daemon.plist",
    "~/Library/Preferences/dev.ccy.diting.desktop.plist",
  ]
end
