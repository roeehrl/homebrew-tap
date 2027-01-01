# Written by hopsesh's release workflow (scripts/package-manifests.sh); edits are overwritten.
cask "hopsesh-app" do
  version "0.12.3"
  sha256 "18d15bc192a1bbd9877609ba30c0f2ed02ef9ce75648c6b5a0e5188ba7ef89ec"

  url "https://github.com/roeehrl/hopsesh/releases/download/v0.12.3/hopsesh-#{version}-macos-universal.dmg"
  name "hopsesh"
  desc "Move Claude Code, Codex, OpenCode and Antigravity sessions between machines"
  homepage "https://codonic.dev/apps/hopsesh"

  auto_updates true
  depends_on macos: :ventura

  app "hopsesh.app"
end
