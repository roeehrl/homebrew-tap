# Written by hopsesh's release workflow (scripts/package-manifests.sh); edits are overwritten.
cask "hopsesh-app" do
  version "0.12.0"
  sha256 "b44cde418aefc2a55676723ed81b7a629b1fa9b0a5372af00c009d93823794a5"

  url "https://github.com/roeehrl/hopsesh/releases/download/v0.12.0/hopsesh-#{version}-macos-universal.dmg"
  name "hopsesh"
  desc "Move Claude Code, Codex, OpenCode and Antigravity sessions between machines"
  homepage "https://codonic.dev/apps/hopsesh"

  auto_updates true
  depends_on macos: :ventura

  app "hopsesh.app"
end
