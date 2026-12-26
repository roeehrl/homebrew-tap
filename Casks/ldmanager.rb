cask "ldmanager" do
  version "0.1.6"
  sha256 "116b6f2e18447462831e0a3abf9aff74cae2c13726576f4bea1b20ca1bc7d738"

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
