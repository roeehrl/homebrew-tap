# Written by hopsesh's release workflow (scripts/package-manifests.sh); edits are overwritten.
class Hopsesh < Formula
  desc "Move Claude Code, Codex, OpenCode and Antigravity sessions between machines"
  homepage "https://github.com/roeehrl/hopsesh"
  version "0.12.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/roeehrl/hopsesh/releases/download/v0.12.3/hopsesh_0.12.3_darwin_arm64.tar.gz"
      sha256 "1302f2b7a71346ac78ed9336725cbdd1b8c63c62dc3f5c4274a307789249f9aa"
    end
    on_intel do
      url "https://github.com/roeehrl/hopsesh/releases/download/v0.12.3/hopsesh_0.12.3_darwin_amd64.tar.gz"
      sha256 "d2e883905e911a1e4855ff919fda5b631010c1ec5abf520ef9c13df8195d614a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/roeehrl/hopsesh/releases/download/v0.12.3/hopsesh_0.12.3_linux_arm64.tar.gz"
      sha256 "23028bfc919e071a896912c09489d08c9ee3195c0d4928b3c49d1eaa16d68ea9"
    end
    on_intel do
      url "https://github.com/roeehrl/hopsesh/releases/download/v0.12.3/hopsesh_0.12.3_linux_amd64.tar.gz"
      sha256 "0b45d26b403574831dd160d68a23ee4886f188bd379ab459c05961a27493bf37"
    end
  end

  def install
    bin.install "hopsesh"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hopsesh version")
  end
end
