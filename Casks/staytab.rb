cask "staytab" do
  version "0.2.1"
  sha256 "675df9c892e825e11fe1d4e110e6aab755598dd144d3ff1fea917fd8865da739"

  url "https://github.com/kang1027/StayTab/releases/download/v#{version}/StayTab-#{version}-20261204121035.dmg"
  name "StayTab"
  desc "Persistent app roster and launcher for Command-Tab switching"
  homepage "https://github.com/kang1027/StayTab"

  livecheck do
    url :url
    strategy :github_latest
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on macos: :ventura

  app "StayTab.app"

  zap trash: [
    "~/.config/staytab",
    "~/Library/Application Support/StayTab",
    "~/Library/Caches/com.kdh.StayTab",
    "~/Library/Preferences/com.kdh.StayTab.plist",
    "~/Library/Saved Application State/com.kdh.StayTab.savedState",
  ]
end
