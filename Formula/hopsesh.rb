# Written by hopsesh's release workflow (scripts/package-manifests.sh); edits are overwritten.
class Hopsesh < Formula
  desc "Move Claude Code, Codex, OpenCode and Antigravity sessions between machines"
  homepage "https://github.com/roeehrl/hopsesh"
  version "0.12.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/roeehrl/hopsesh/releases/download/v0.12.0/hopsesh_0.12.0_darwin_arm64.tar.gz"
      sha256 "4f4c6eb71f357e96a729e831c440e6ae8466a0b4f2a48ccb220976ff5df37934"
    end
    on_intel do
      url "https://github.com/roeehrl/hopsesh/releases/download/v0.12.0/hopsesh_0.12.0_darwin_amd64.tar.gz"
      sha256 "0d6a4bcc4b6b586f42af4621eeace82a91cd8334c05240545896b3230e1784cb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/roeehrl/hopsesh/releases/download/v0.12.0/hopsesh_0.12.0_linux_arm64.tar.gz"
      sha256 "0f80dd29a9e272280fc933fcb9dd7ad9a15a2840be15e3c39585248887e3863d"
    end
    on_intel do
      url "https://github.com/roeehrl/hopsesh/releases/download/v0.12.0/hopsesh_0.12.0_linux_amd64.tar.gz"
      sha256 "a6e25653ea45e150496cce5c01fa39c9f4d27e967728b7fd554a73d0ef9edf10"
    end
  end

  def install
    bin.install "hopsesh"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hopsesh version")
  end
end
