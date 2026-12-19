# Written by hopsesh's release workflow (scripts/package-manifests.sh); edits are overwritten.
class Hopsesh < Formula
  desc "Move Claude Code, Codex, OpenCode and Antigravity sessions between machines"
  homepage "https://github.com/roeehrl/hopsesh"
  version "0.10.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/roeehrl/hopsesh/releases/download/v0.10.0/hopsesh_0.10.0_darwin_arm64.tar.gz"
      sha256 "4199552ba3555fa82c8d02fb1ad9fe51db3fe541f0eeac2c205df6fa5e02a982"
    end
    on_intel do
      url "https://github.com/roeehrl/hopsesh/releases/download/v0.10.0/hopsesh_0.10.0_darwin_amd64.tar.gz"
      sha256 "d34bfaf1be1834ccd85945dc180ca9882b90db3dae19d3a233f3c940f244625f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/roeehrl/hopsesh/releases/download/v0.10.0/hopsesh_0.10.0_linux_arm64.tar.gz"
      sha256 "9829c8638f7f03612857b888237b3b3bf3a5f7cbb82e12990866755986566597"
    end
    on_intel do
      url "https://github.com/roeehrl/hopsesh/releases/download/v0.10.0/hopsesh_0.10.0_linux_amd64.tar.gz"
      sha256 "25a64d0f6894a0656901af2678f8bc32ee6ac76d20df0bab37bfbc5ceb01711e"
    end
  end

  def install
    bin.install "hopsesh"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hopsesh version")
  end
end
