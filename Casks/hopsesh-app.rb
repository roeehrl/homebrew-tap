# Written by hopsesh's release workflow (scripts/package-manifests.sh); edits are overwritten.
cask "hopsesh-app" do
  version "0.9.0"
  sha256 "fe6906345f6b556c87bff68e3a8f2a56d1a4696bc815c96a621cc33da6121fec"

  url "https://github.com/roeehrl/hopsesh/releases/download/v0.9.0/hopsesh-#{version}-macos-universal.dmg"
  name "hopsesh"
  desc "Move Claude Code, Codex and OpenCode sessions between machines and agents"
  homepage "https://codonic.dev/apps/hopsesh"

  auto_updates true
  depends_on macos: :ventura

  app "hopsesh.app"
end
