cask "hidecore" do
  version "0.2.0"
  sha256 "6c787664f65e52479039cf0b1708fe8625bcb2382c731c5d12f117346296acd4"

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
