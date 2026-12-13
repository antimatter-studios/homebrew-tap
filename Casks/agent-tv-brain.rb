# agent-tv-brain — the household brain in the menu bar.
#
# version and sha256 are owned by tap-sync, which reads projects.json, downloads the
# declared asset from the release and computes the digest itself. Do not edit them by
# hand.
#
# Built from the agent-tv repository's desktop/ folder, signed with the christhomas
# Developer ID and notarized on every release. Apple Silicon only.
cask "agent-tv-brain" do
  version "0.1.0"
  sha256 "7e461e85a5612a2ba6cc1efc929f606d2711863c21d5f49e8b9ac2cc507a9abb"

  url "https://github.com/antimatter-studios/homebrew-tap/releases/download/agent-tv-brain-v#{version}/AgentTVBrain-#{version}-darwin-arm64.zip"
  name "Agent TV Brain"
  desc "Menu bar app for the household brain dashboard"
  homepage "https://github.com/antimatter-studios/homebrew-tap"

  livecheck do
    url :url
    strategy :github_latest
    regex(/agent-tv-brain-v?(\d+(?:\.\d+)+)/i)
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Agent TV Brain.app"

  uninstall quit: "com.antimatterstudios.agenttv.brain",
            launchctl: "com.antimatterstudios.agenttv.brain"

  zap trash: [
    "~/Library/Application Support/com.antimatterstudios.agenttv.brain",
    "~/Library/Caches/com.antimatterstudios.agenttv.brain",
    "~/Library/HTTPStorages/com.antimatterstudios.agenttv.brain",
    "~/Library/LaunchAgents/com.antimatterstudios.agenttv.brain.plist",
    "~/Library/Preferences/com.antimatterstudios.agenttv.brain.plist",
    "~/Library/WebKit/com.antimatterstudios.agenttv.brain",
  ]
end
