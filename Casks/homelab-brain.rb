# homelab-brain — the household brain in the menu bar.
#
# version and sha256 are owned by tap-sync, which reads projects.json, downloads the
# declared asset from the release and computes the digest itself. Do not edit them by
# hand.
#
# Built from the agent-tv repository's desktop/ folder, signed with the christhomas
# Developer ID and notarized on every release. Apple Silicon only.
cask "homelab-brain" do
  version "0.3.1921"
  sha256 "f3acdffc86b1e8b312e73cfa54b2ec241ae4e584d8591ca21758a17a507a5b9b"

  url "https://github.com/antimatter-studios/homebrew-tap/releases/download/homelab-brain-v#{version}/HomelabBrain-#{version}-darwin-arm64.zip"
  name "Homelab Brain"
  desc "Menu bar app for the household brain dashboard"
  homepage "https://github.com/antimatter-studios/homebrew-tap"

  livecheck do
    url :url
    strategy :github_latest
    regex(/homelab-brain-v?(\d+(?:\.\d+)+)/i)
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Homelab Brain.app"

  uninstall launchctl: "com.antimatterstudios.homelab.brain",
            quit:      "com.antimatterstudios.homelab.brain"

  zap trash: [
    "~/Library/Application Support/com.antimatterstudios.homelab.brain",
    "~/Library/Caches/com.antimatterstudios.homelab.brain",
    "~/Library/HTTPStorages/com.antimatterstudios.homelab.brain",
    "~/Library/LaunchAgents/com.antimatterstudios.homelab.brain.plist",
    "~/Library/Preferences/com.antimatterstudios.homelab.brain.plist",
    "~/Library/WebKit/com.antimatterstudios.homelab.brain",
  ]
end
