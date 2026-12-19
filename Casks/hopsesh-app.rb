# Written by hopsesh's release workflow (scripts/package-manifests.sh); edits are overwritten.
cask "hopsesh-app" do
  version "0.10.0"
  sha256 "7654638d547cbd39c49757a4d4c38eb650def6b994855f4097cce8c03b94556b"

  url "https://github.com/roeehrl/hopsesh/releases/download/v0.10.0/hopsesh-#{version}-macos-universal.dmg"
  name "hopsesh"
  desc "Move Claude Code, Codex, OpenCode and Antigravity sessions between machines"
  homepage "https://codonic.dev/apps/hopsesh"

  auto_updates true
  depends_on macos: :ventura

  app "hopsesh.app"
end
