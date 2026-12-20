# Written by hopsesh's release workflow (scripts/package-manifests.sh); edits are overwritten.
class Hopsesh < Formula
  desc "Move Claude Code, Codex, OpenCode and Antigravity sessions between machines"
  homepage "https://github.com/roeehrl/hopsesh"
  version "0.11.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/roeehrl/hopsesh/releases/download/v0.11.0/hopsesh_0.11.0_darwin_arm64.tar.gz"
      sha256 "57349ecc711de9652efb03118643d00af1d41b38fb14a2ef4f95a0b2fdbddc6a"
    end
    on_intel do
      url "https://github.com/roeehrl/hopsesh/releases/download/v0.11.0/hopsesh_0.11.0_darwin_amd64.tar.gz"
      sha256 "adb7c715700b978b1cd565ac9cdbe78236583f04d0f911135ef2bc4a0c4ef0f4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/roeehrl/hopsesh/releases/download/v0.11.0/hopsesh_0.11.0_linux_arm64.tar.gz"
      sha256 "da2d9ffef039ffed4c070bf0d798c26266d9be9a7a30f59fd75034b2d7179fe5"
    end
    on_intel do
      url "https://github.com/roeehrl/hopsesh/releases/download/v0.11.0/hopsesh_0.11.0_linux_amd64.tar.gz"
      sha256 "9b9fe412bd6f9d38bb0b0d109705cc96f11389a248ec994c4811ed97e9c7bdb3"
    end
  end

  def install
    bin.install "hopsesh"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hopsesh version")
  end
end
