cask "ldmanager" do
  version "0.1.7"
  sha256 "0dc247564289b5266262e736c0eea1dd823b8a48c1370c14ae459b2f7759b3ff"

  url "https://github.com/roeehrl/ldmanager/releases/download/v#{version}/LD-Manager.dmg"
  name "LD Manager"
  desc "See, diagnose and fix launchd agents and daemons"
  homepage "https://codonic.dev/apps/ldmanager"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "LD Manager.app"
  binary "#{appdir}/LD Manager.app/Contents/Helpers/ldm"
end
