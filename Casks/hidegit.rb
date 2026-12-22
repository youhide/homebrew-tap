cask "hidegit" do
  version "0.1.0"
  sha256 "af92c09e85709f2a058f76a2f16459bdb47253af1e5db51cc3d03a6e3cbda16d"

  url "https://github.com/youhide/hideGit/releases/download/v#{version}/hideGit-#{version}-macos-universal.dmg"
  name "hideGit"
  desc "Simple, native Git client with a commit graph and pull request alerts"
  homepage "https://youhide.github.io/hideGit/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :big_sur"

  app "hideGit.app"
  binary "#{appdir}/hideGit.app/Contents/MacOS/hidegit", target: "hidegit"

  uninstall quit:   "com.youhide.hidegit"

  zap trash: [
    "~/Library/Application Support/com.youhide.hidegit",
    "~/Library/Preferences/com.youhide.hidegit.plist",
    "~/Library/Saved Application State/com.youhide.hidegit.savedState",
  ]
end
