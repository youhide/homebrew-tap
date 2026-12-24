cask "hideterm" do
  version "0.1.19"
  sha256 "73fcd6d55ea35bd814c341930fbb7ab3afbdebef12e127ba4ec6fede9c247d8f"

  url "https://github.com/youhide/hideTerm/releases/download/v#{version}/hideTerm-#{version}-macos-universal.dmg"
  name "hideTerm"
  desc "Fast, beautiful terminal written in Rust and drawn on the GPU"
  homepage "https://youhide.github.io/hideTerm/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "hideTerm.app"
  binary "#{appdir}/hideTerm.app/Contents/MacOS/hideterm", target: "hideterm"

  zap trash: [
    "~/.config/hideterm",
    "~/Library/Saved Application State/io.github.youhide.hideterm.savedState",
  ]
end
