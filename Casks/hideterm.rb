cask "hideterm" do
  version "0.1.21"
  sha256 "0962bd2003ffe0818db239c70f9e037b7d4c0292f159ae8b368d291097f21458"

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
