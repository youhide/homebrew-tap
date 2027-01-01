cask "hidecore" do
  version "0.9.2"
  sha256 "2dad54ececfe09a184b7f7460c372e10c93875ef0197d0e45337e4e627cf9df2"

  url "https://github.com/youhide/hideCore/releases/download/v#{version}/hideCore-#{version}-macos-universal.dmg"
  name "hideCore"
  desc "Native, fast Docker engine and Linux machines"
  homepage "https://youhide.github.io/hideCore/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "hideCore.app"
  binary "#{appdir}/hideCore.app/Contents/MacOS/hidecore", target: "hidecore"

  uninstall quit:   "io.github.youhide.hidecore",
            script: {
              executable:   "#{appdir}/hideCore.app/Contents/MacOS/hidecore",
              args:         ["leave"],
              must_succeed: false,
            }

  zap trash: [
    "~/.config/hidecore",
    "~/.hidecore",
    "~/Library/Preferences/io.github.youhide.hidecore.plist",
    "~/Library/Saved Application State/io.github.youhide.hidecore.savedState",
  ]
end
