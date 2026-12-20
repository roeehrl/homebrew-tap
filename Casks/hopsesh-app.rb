# Written by hopsesh's release workflow (scripts/package-manifests.sh); edits are overwritten.
cask "hopsesh-app" do
  version "0.11.0"
  sha256 "34bcde40504b0782844f5d147db6480ace54cf182b61e5fa963925ba4042be63"

  url "https://github.com/roeehrl/hopsesh/releases/download/v0.11.0/hopsesh-#{version}-macos-universal.dmg"
  name "hopsesh"
  desc "Move Claude Code, Codex, OpenCode and Antigravity sessions between machines"
  homepage "https://codonic.dev/apps/hopsesh"

  auto_updates true
  depends_on macos: :ventura

  app "hopsesh.app"
end
