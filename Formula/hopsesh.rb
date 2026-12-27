# Written by hopsesh's release workflow (scripts/package-manifests.sh); edits are overwritten.
class Hopsesh < Formula
  desc "Move Claude Code, Codex, OpenCode and Antigravity sessions between machines"
  homepage "https://github.com/roeehrl/hopsesh"
  version "0.12.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/roeehrl/hopsesh/releases/download/v0.12.2/hopsesh_0.12.2_darwin_arm64.tar.gz"
      sha256 "3c746adb43601db388444c65314843e74dbb487c9163a2836db501869d41a5e2"
    end
    on_intel do
      url "https://github.com/roeehrl/hopsesh/releases/download/v0.12.2/hopsesh_0.12.2_darwin_amd64.tar.gz"
      sha256 "2daf90a491486b16035637ef1c7efb19f4c0d30d0906ab39881005615ce3ae1b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/roeehrl/hopsesh/releases/download/v0.12.2/hopsesh_0.12.2_linux_arm64.tar.gz"
      sha256 "04a647649321edd236b60f5083ade8efece1ec633bb0fb17fe3d6ae4204b2075"
    end
    on_intel do
      url "https://github.com/roeehrl/hopsesh/releases/download/v0.12.2/hopsesh_0.12.2_linux_amd64.tar.gz"
      sha256 "16fa65b576c4267f97bf6e8ddc91d521fbda24fb63e075338738c48827fec3a3"
    end
  end

  def install
    bin.install "hopsesh"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hopsesh version")
  end
end
