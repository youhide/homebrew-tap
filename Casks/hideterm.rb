cask "hideterm" do
  version "0.1.9"
  sha256 "e260c2f1f4f26c5d3cab6b2e38a07facf9175e715eced857fd675872a7386d0b"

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
