# Written by hopsesh's release workflow (scripts/package-manifests.sh); edits are overwritten.
class Hopsesh < Formula
  desc "Move Claude Code, Codex and OpenCode sessions between machines and agents"
  homepage "https://github.com/roeehrl/hopsesh"
  version "0.9.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/roeehrl/hopsesh/releases/download/v0.9.0/hopsesh_0.9.0_darwin_arm64.tar.gz"
      sha256 "a9b38a38d5d46f28f399ea62d61297a3c44199abc3179224c7c0261b1630d8fd"
    end
    on_intel do
      url "https://github.com/roeehrl/hopsesh/releases/download/v0.9.0/hopsesh_0.9.0_darwin_amd64.tar.gz"
      sha256 "ea66b554143d8fc0bde64583adbd15e8be8b8bbe4e30d141cd92a2a630e9e8d2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/roeehrl/hopsesh/releases/download/v0.9.0/hopsesh_0.9.0_linux_arm64.tar.gz"
      sha256 "b54d56d3fd3f386a84b619c1e27e55846ea10beb83d0c24846d350d1e00f70db"
    end
    on_intel do
      url "https://github.com/roeehrl/hopsesh/releases/download/v0.9.0/hopsesh_0.9.0_linux_amd64.tar.gz"
      sha256 "df81edd05c17fc2dad603eee6dae1805e9bc7e264bc1a50e0023834282a3da03"
    end
  end

  def install
    bin.install "hopsesh"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hopsesh version")
  end
end
