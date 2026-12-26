# Written by hopsesh's release workflow (scripts/package-manifests.sh); edits are overwritten.
cask "hopsesh-app" do
  version "0.12.1"
  sha256 "08a852049b40151c9a0da79d324f9bf47f7522f05c3f9e134a942a75557375a4"

  url "https://github.com/roeehrl/hopsesh/releases/download/v0.12.1/hopsesh-#{version}-macos-universal.dmg"
  name "hopsesh"
  desc "Move Claude Code, Codex, OpenCode and Antigravity sessions between machines"
  homepage "https://codonic.dev/apps/hopsesh"

  auto_updates true
  depends_on macos: :ventura

  app "hopsesh.app"
end
