# Written by hopsesh's release workflow (scripts/package-manifests.sh); edits are overwritten.
class Hopsesh < Formula
  desc "Move Claude Code, Codex, OpenCode and Antigravity sessions between machines"
  homepage "https://github.com/roeehrl/hopsesh"
  version "0.12.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/roeehrl/hopsesh/releases/download/v0.12.1/hopsesh_0.12.1_darwin_arm64.tar.gz"
      sha256 "2d8194ad85d81a3c4430ff69d6ff9365e03eca40d3a89e219359ecc154b5bdc2"
    end
    on_intel do
      url "https://github.com/roeehrl/hopsesh/releases/download/v0.12.1/hopsesh_0.12.1_darwin_amd64.tar.gz"
      sha256 "a7da0c33dc10ca7a80e33d8305f789b68817079a770f37431cb34cb802898105"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/roeehrl/hopsesh/releases/download/v0.12.1/hopsesh_0.12.1_linux_arm64.tar.gz"
      sha256 "5574028d5a7ebe46e57a1488cb7812f5a13236ea47b250ddf8ab292631d71463"
    end
    on_intel do
      url "https://github.com/roeehrl/hopsesh/releases/download/v0.12.1/hopsesh_0.12.1_linux_amd64.tar.gz"
      sha256 "b0de0480205d75c16b35f8a2e334f2040533c171c4d67152edab6c7b8dc0893f"
    end
  end

  def install
    bin.install "hopsesh"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hopsesh version")
  end
end
