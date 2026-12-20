cask "hideterm" do
  version "0.1.2"
  sha256 "beb8d77d43ac8eac06e65458398795d2e60d26cebb6d2e0966e67d5e6040540a"

  url "https://github.com/youhide/hideTerm/releases/download/v#{version}/hideTerm-#{version}-macos-universal.dmg"
  name "hideTerm"
  desc "Fast, iTerm2-style terminal written in Rust and drawn on the GPU"
  homepage "https://youhide.github.io/hideTerm/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :big_sur"

  app "hideTerm.app"
  binary "#{appdir}/hideTerm.app/Contents/MacOS/hideterm", target: "hideterm"

  # Not notarized yet: without this, macOS refuses to open it.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/hideTerm.app"]
  end

  zap trash: [
    "~/.config/hideterm",
    "~/Library/Saved Application State/io.github.youhide.hideterm.savedState",
  ]
end
