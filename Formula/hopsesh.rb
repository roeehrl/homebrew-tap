# Written by hopsesh's release workflow (scripts/package-manifests.sh); edits are overwritten.
class Hopsesh < Formula
  desc "Move Claude Code, Codex and OpenCode sessions between machines and agents"
  homepage "https://github.com/roeehrl/hopsesh"
  version "0.9.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/roeehrl/hopsesh/releases/download/v0.9.1/hopsesh_0.9.1_darwin_arm64.tar.gz"
      sha256 "1ff7be31ad98a4b120312770bdcd1593a40ea45edb0b46ae95a0b45dd755f93d"
    end
    on_intel do
      url "https://github.com/roeehrl/hopsesh/releases/download/v0.9.1/hopsesh_0.9.1_darwin_amd64.tar.gz"
      sha256 "ef56cb91ce20b2674a762b785d294a0e2d456fae3b77bbac016e27f9940d7ab6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/roeehrl/hopsesh/releases/download/v0.9.1/hopsesh_0.9.1_linux_arm64.tar.gz"
      sha256 "7e951eb6254db5d47871a8a011003fbcdee5108957cd67d10be1e35df1de2726"
    end
    on_intel do
      url "https://github.com/roeehrl/hopsesh/releases/download/v0.9.1/hopsesh_0.9.1_linux_amd64.tar.gz"
      sha256 "51d34ee091f5a9af3ae29750b151bd3357dad882874101ef6a2b004bfcfaf80d"
    end
  end

  def install
    bin.install "hopsesh"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hopsesh version")
  end
end
