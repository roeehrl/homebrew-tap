# Written by hopsesh's release workflow (scripts/package-manifests.sh); edits are overwritten.
cask "hopsesh-app" do
  version "0.9.1"
  sha256 "6c6c1317f84cb1428d09e63229db3926912cccc0e0eac2a581583ebd4eea8a94"

  url "https://github.com/roeehrl/hopsesh/releases/download/v0.9.1/hopsesh-#{version}-macos-universal.dmg"
  name "hopsesh"
  desc "Move Claude Code, Codex and OpenCode sessions between machines and agents"
  homepage "https://codonic.dev/apps/hopsesh"

  auto_updates true
  depends_on macos: :ventura

  app "hopsesh.app"
end
