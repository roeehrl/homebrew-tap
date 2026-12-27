# Written by hopsesh's release workflow (scripts/package-manifests.sh); edits are overwritten.
cask "hopsesh-app" do
  version "0.12.2"
  sha256 "dc0b45b4f46932ef818ff2df415d62a2398219ce869aeb5f08578ecd58dbbcfb"

  url "https://github.com/roeehrl/hopsesh/releases/download/v0.12.2/hopsesh-#{version}-macos-universal.dmg"
  name "hopsesh"
  desc "Move Claude Code, Codex, OpenCode and Antigravity sessions between machines"
  homepage "https://codonic.dev/apps/hopsesh"

  auto_updates true
  depends_on macos: :ventura

  app "hopsesh.app"
end
